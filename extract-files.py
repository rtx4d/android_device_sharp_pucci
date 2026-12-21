#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'hardware/qcom-caf/sdm845',
    'vendor/qcom/opensource/display',
    'vendor/sharp/sdm845-common',
]


QDCM_MODES = '2|3|4|20|21|22'

blob_fixups: blob_fixups_user_type = {
    'vendor/etc/qdcm_calib_data_sharp_1080p_cmd_mode_dsi_panel_dual.xml': blob_fixup()
        .regex_replace(rf'(?s)[ \t]*<Mode ModeID="(?!(?:{QDCM_MODES})")\d+".*?</Mode>\r?\n', '')
        .regex_replace(r'NumModes="\d+" DefaultMode="\d+"', 'NumModes="6" DefaultMode="3"')
        .regex_replace('Disable="0"', 'Disable="false"')
        .regex_replace(r'(<Mode ModeID="(?:2|4|20|21|22)" [^>]*?) DynamicRange="\w+" PictureQuality="\w+" ColorGamut="\w+"', r'\1')
        .regex_replace(r'(<Mode ModeID="3" [^>]*)IsDefaultMode="0"', r'\1IsDefaultMode="1"'),
    ('vendor/lib64/camera/components/com.vidhance.node.processing.so', 'vendor/lib64/hw/camera.qcom.so'): blob_fixup()
        .add_needed('libcomparetf2_shim.so'),
    'vendor/lib64/libvidhance.so': blob_fixup()
        .add_needed('libcomparetf2_shim.so')
        .add_needed('libdemangle.so'),
}  # fmt: skip

module = ExtractUtilsModule(
    'pucci',
    'sharp',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(module, 'sdm845-common', module.vendor)
    utils.run()
