From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi: 1.4.2 -> 1.5.0
Date: Sun, 11 Mar 2018 13:48:51 +0000
Message-ID: <34519.c372116976@nixpkgs.nixlore.dev>
In-Reply-To: <34519@nixpkgs.nixlore.dev>
References: <34519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34519#issuecomment-372116976
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the change suggested by @Mic92 this fails still:


```
FAIL: subprojects/libnkutils/tests/gtk-settings
===============================================

/nkutils/gtk-settings/4.0/boolean: **
ERROR:subprojects/libnkutils/tests/gtk-settings.c:100:_nk_gtk_settings_tests_func: 'ret' should be TRUE
FAIL
/nkutils/gtk-settings/4.0/uint64: **
ERROR:subprojects/libnkutils/tests/gtk-settings.c:112:_nk_gtk_settings_tests_func: 'ret' should be TRUE
**
ERROR:subprojects/libnkutils/tests/gtk-settings.c:113:_nk_gtk_settings_tests_func: assertion failed (value == data->value.int64): (3530962845198832513 == 300)
FAIL
/nkutils/gtk-settings/4.0/string: **
ERROR:subprojects/libnkutils/tests/gtk-settings.c:121:_nk_gtk_settings_tests_func: 'ret' should be TRUE
FAIL subprojects/libnkutils/tests/gtk-settings.test (exit status: 139)
```

Homepage updated, though.
