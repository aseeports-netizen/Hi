LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := client

LOCAL_CFLAGS := -Wno-error=format-security -fvisibility=hidden -ffunction-sections -fdata-sections -w -fno-rtti -fno-exceptions -fpermissive
LOCAL_CPPFLAGS := -Wno-error=format-security -Wno-error=c++11-narrowing -fvisibility=hidden -ffunction-sections -fdata-sections -w -s -std=c++17 -fms-extensions -fno-rtti -fno-exceptions -fpermissive
LOCAL_LDFLAGS := -Wl,--gc-sections,--strip-all -llog
LOCAL_ARM_MODE := arm

LOCAL_C_INCLUDES := \
	$(LOCAL_PATH) \
	$(LOCAL_PATH)/LOGIN \
	$(LOCAL_PATH)/LOGIN/cpr \
	$(LOCAL_PATH)/LOGIN/Oxorany \
	$(LOCAL_PATH)/LOGIN/openssl \
	$(LOCAL_PATH)/LOGIN/curl \
	$(LOCAL_PATH)/LOGIN/xChanCrypt

CLIENT_SRC_FILES := $(wildcard $(LOCAL_PATH)/*.cpp)
LOGIN_SRC_FILES := $(wildcard $(LOCAL_PATH)/LOGIN/*.cpp)
LOGIN_CPR_SRC_FILES := $(wildcard $(LOCAL_PATH)/LOGIN/cpr/*.cpp)
LOGIN_OXORANY_SRC_FILES := $(wildcard $(LOCAL_PATH)/LOGIN/Oxorany/*.cpp)

LOCAL_SRC_FILES := \
	$(CLIENT_SRC_FILES:$(LOCAL_PATH)/%=%) \
	$(LOGIN_SRC_FILES:$(LOCAL_PATH)/%=%) \
	$(LOGIN_CPR_SRC_FILES:$(LOCAL_PATH)/%=%) \
	$(LOGIN_OXORANY_SRC_FILES:$(LOCAL_PATH)/%=%)

LOCAL_CPP_FEATURES := exceptions
LOCAL_LDLIBS := -llog -landroid -lz

LOCAL_STATIC_LIBRARIES := libcurl libssl libcrypto libnghttp2

include $(BUILD_SHARED_LIBRARY)

include $(CLEAR_VARS)
LOCAL_MODULE := libcurl
LOCAL_SRC_FILES := LOGIN/lib/$(TARGET_ARCH_ABI)/libcurl.a
include $(PREBUILT_STATIC_LIBRARY)

include $(CLEAR_VARS)
LOCAL_MODULE := libssl
LOCAL_SRC_FILES := LOGIN/lib/$(TARGET_ARCH_ABI)/libssl.a
include $(PREBUILT_STATIC_LIBRARY)

include $(CLEAR_VARS)
LOCAL_MODULE := libcrypto
LOCAL_SRC_FILES := LOGIN/lib/$(TARGET_ARCH_ABI)/libcrypto.a
include $(PREBUILT_STATIC_LIBRARY)

include $(CLEAR_VARS)
LOCAL_MODULE := libnghttp2
LOCAL_SRC_FILES := LOGIN/lib/$(TARGET_ARCH_ABI)/libnghttp2.a
include $(PREBUILT_STATIC_LIBRARY)
