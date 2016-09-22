From: "s1lvester" <s1lvester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Thu, 22 Sep 2016 18:10:32 +0000
Message-ID: <18844.c248982531@nixpkgs.nixlore.dev>
In-Reply-To: <18844@nixpkgs.nixlore.dev>
References: <18844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18844#issuecomment-248982531
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this builds just fine on my laptop running 16.09 beta but I'm not able to run the damn thing.
I think the problem is related to the libs and qtplugins which are bundled with the application.

Does anyone have an idea how to fix this?

``` bash
bin/enpass: /nix/store/55azyw1bcrzn8q5ganaav0cnqs2viwdn-openssl-1.0.2i/lib/libcrypto.so.1.0.0: no version information available (required by bin/enpass)
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
QWidget::setTabOrder: 'first' and 'second' must be in the same window
QWidget::setTabOrder: 'first' and 'second' must be in the same window
QWizardPage::addField: Duplicate field 'register.password'
Cannot mix incompatible Qt library (version 0x50600) with this library (version 0x50601)
[1]    8103 abort      bin/enpass
```
