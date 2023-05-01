# Copyright (C) 2017-2020 crDroid Android Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
LOCAL_PATH := $(call my-dir)
include $(call all-subdir-makefiles,$(LOCAL_PATH))

DEVICE_PACKAGE_OVERLAYS += vendor/addons/overlay/common
PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += vendor/addons/overlay/common

ifeq ($(EXTRA_FOD_ANIMATIONS),true)
PRODUCT_PACKAGES += \
    FodAnimationResources
endif

ifeq ($(TARGET_HAS_FOD),true)
DEVICE_PACKAGE_OVERLAYS += vendor/addons/overlay/fod-icons
PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += vendor/addons/overlay/fod-icons
endif

PRODUCT_COPY_FILES += \
    vendor/addons/prebuilt/product/etc/sysconfig/dialer_experience.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/dialer_experience.xml \
    vendor/addons/prebuilt/product/etc/sysconfig/google.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/google.xml \
    vendor/addons/prebuilt/product/etc/sysconfig/google_build.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/google_build.xml \
    vendor/addons/prebuilt/product/etc/sysconfig/google_exclusives_enable.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/google_exclusives_enable.xml \
    vendor/addons/prebuilt/product/etc/sysconfig/google-hiddenapi-package-whitelist.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/google-hiddenapi-package-whitelist.xml \
    vendor/addons/prebuilt/product/etc/sysconfig/nexus.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/nexus.xml \
    vendor/addons/prebuilt/product/etc/sysconfig/pixel_2016_exclusive.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/pixel_2016_exclusive.xml

# Include {Lato,Rubik} fonts
$(call inherit-product-if-exists, external/google-fonts/lato/fonts.mk)
$(call inherit-product-if-exists, external/google-fonts/rubik/fonts.mk)

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,vendor/addons/prebuilt/product/fonts,$(TARGET_COPY_OUT_PRODUCT)/fonts)

PRODUCT_PACKAGES += \
    HarmonyOS-Sans-Italic.ttf \
    HarmonyOS-Sans.ttf \
    Lexend-VF.ttf \
    Manrope-VF.ttf \
    RobotoFallback-VF.ttf

# Font overlays
PRODUCT_PACKAGES += \
    FontAccuratistOverlay \
    FontAclonicaOverlay \
    FontAmaranteOverlay \
    FontArbutusSourceOverlay \
    FontArvoLatoOverlay \
    FontBariolOverlay \
    FontCagliostroOverlay \
    FontCoconOverlay \
    FontComfortaaOverlay \
    FontComicSansOverlay \
    FontCooljazzOverlay \
    FontCoolstoryOverlay \
    FontEvolveSansOverlay \
    FontExotwoOverlay \
    FontFifa2018Overlay \
    FontFluidSansOverlay \
    FontFucekOverlay \
    FontGoogleSansOverlay \
    FontGrandHotelOverlay \
    FontGoogleSansMediumOverlay \
    FontHarmonySansOverlay \
    FontInterSourceOverlay \
    FontJTLeonorOverlay \
    FontLGSmartGothicOverlay \
    FontLemonMilkOverlay \
    FontLinotteOverlay \
    FontManropeOverlay \
    FontMiSansOverlay \
    FontNokiaPureOverlay \
    FontNothingDotHeadlineOverlay \
    FontNothingDotOverlay \
    FontNotoSerifSource \
    FontNunitoOverlay \
    FontOdudaOverlay \
    FontOnePlusSansOverlay \
    FontOnePlusSlateOverlay \
    FontOneUISansOverlay \
    FontOppoSansOverlay \
    FontOswaldOverlay \
    FontProductSansVHOverlay \
    FontQuandoOverlay \
    FontRedressedOverlay \
    FontReemKufiOverlay \
    FontRobotoCondensedOverlay \
    FontRobotoOverlay \
    FontRosemaryOverlay \
    FontRubikRubikOverlay \
    FontSamsungOneOverlay \
    FontSanFranciscoDisplayProSourceOverlay \
    FontSimpleDaySourceOverlay \
    FontSonySketchOverlay \
    FontStoropiaOverlay \
    FontSurferOverlay \
    FontUbuntuOverlay \
    FontCircularStdOverlay \
    FontBlazmaHyperwaveOverlay \
    FontCardelinaOverlay \
    FontCookieRunOverlay \
    FontGemsbuckPunkMonoObliqueOverlay \
    FontGiganticFSHezaedrusOverlay \
    FontJicaletaOverlay \
    FontJustSansOverlay \
    FontPunkMonoOverlay \
    FontVladivostokOverlay \
    FontDotComOverlay

# Data icons
PRODUCT_PACKAGES += \
    AuroraDataOverlay \
    FaintUIDataOverlay \
    GradiconDataOverlay \
    LornDataOverlay \
    PlumpyDataOverlay

# Icon Data
PRODUCT_PACKAGES += \
    IconDataDefault \
    IconDataFive \
    IconDataFour \
    IconDataOne \
    IconDataThree \
    IconDataTwo

# Statusbar Icons
PRODUCT_PACKAGES += \
        AquariumSignalOverlay \
        BarsSignalOverlay \
        ButterflySignalOverlay \
        BananaSignalOverlay \
        CircleSignalOverlay \
        DaunSignalOverlay \
        DecSignalOverlay \
        DeepSignalOverlay \
        DottedSignalOverlay \
        EqualSignalOverlay \
        FanSignalOverlay \
        HuaweiSignalOverlay \
        HeartbeatSignalOverlay \
        InsideSignalOverlay \
        IosSignalOverlay \
        MiniSignalOverlay \
        OdinSignalOverlay \
        PillsSignalOverlay \
        RelSignalOverlay \
        RomanSignalOverlay \
        RoundSignalOverlay \
        ScrollSignalOverlay \
        SeaSignalOverlay \
        SneakySignalOverlay \
        StackSignalOverlay \
        StrokeSignalOverlay \
        WannuiSignalOverlay \
        WavySignalOverlay \
        WindowsSignalOverlay \
        WingSignalOverlay \
        XperiaSignalOverlay \
        ZigZagSignalOverlay \
        AiirOSignalOverlay \
    	AuroraSignalOverlay \
    	BoldSignalOverlay \
    	CapsuleSignalOverlay \
    	FaintUISignalOverlay \
    	ForlornSignalOverlay \
    	GlummySignalOverlay \
    	GradiconSignalOverlay \
    	HollowSignalOverlay \
    	IOSSignalOverlay \
    	JapaneseSignalOverlay \
    	KoalaSignalOverlay \
    	LinealSignalOverlay \
    	LinearSignalOverlay \
    	PlumpySignalOverlay \
    	RouterSignalOverlay \
    	HeartbeatSignalOverlay \
    	ScaleSignalOverlay \
    	SpiralSignalOverlay \
    	TowerSignalOverlay \
    	WaffleSignalOverlay \
    	LineDotSignalOverlay \
    	NumberSignalOverlay \
    	WindySignalOverlay \
    	MicroWaveSignalOverlay \
        SharpSignalOverlay \
        NinjaSignalOverlay \
        NothingDotSignalOverlay \
        SleekSignalOverlay
        
# Wi-Fi Icons
PRODUCT_PACKAGES += \
    BarsWiFiOverlay \
    InsideWiFiOverlay \
    RoundWiFiOverlay \
    SneakyWiFiOverlay \
    StrokeWiFiOverlay \
    WavyWiFiOverlay \
    WeedWiFiOverlay \
    XperiaWiFiOverlay \
    ZigZagWiFiOverlay \
    AiirOWiFiOverlay \
    AuroraWiFiOverlay \
    BoldWiFiOverlay \
    CapsuleWiFiOverlay \
    FaintUIWiFiOverlay \
    ForlornWiFiOverlay \
    GlummyWiFiOverlay \
    GradiconWiFiOverlay \
    HollowWiFiOverlay \
    IosWiFiOverlay \
    JapaneseWiFiOverlay \
    KoalaWiFiOverlay \
    LinealWiFiOverlay \
    LinearWiFiOverlay \
    PlumpyWiFiOverlay \
    RouterWiFiOverlay \
    ScaleWiFiOverlay \
    SpiralWiFiOverlay \
    TowerWiFiOverlay \
    WaffleWiFiOverlay \
    LineDotWiFiOverlay \
    NumberWiFiOverlay \
    WindyWiFiOverlay \
    LandscapeWiFiOverlay \
    MicroWaveWiFiOverlay \
    SharpWiFiOverlay \
    NothingDotWiFiOverlay

# Navbar styles
PRODUCT_PACKAGES += \
    NavbarAndroidOverlay \
    NavbarAsusOverlay \
    NavbarMotoOverlay \
    NavbarNexusOverlay \
    NavbarOldOverlay \
    NavbarOnePlusOverlay \
    NavbarOneUiOverlay \
    NavbarSammyOverlay \
    NavbarTecnoCamonOverlay \
    NavbarDoraOverlay
