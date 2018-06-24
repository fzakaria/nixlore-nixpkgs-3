From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 0.12.1 -> 0.13.0
Date: Sun, 24 Jun 2018 21:24:36 +0000
Message-ID: <42336.c399788747@nixpkgs.nixlore.dev>
In-Reply-To: <42336@nixpkgs.nixlore.dev>
References: <42336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42336#issuecomment-399788747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42336&attempt_id=e84edf04-9969-46cb-b370-3344f49ccd1d)

Attempted: streamlink

Partial log (click to expand)
```
test_language_code_us (tests.test_localization.TestLocalizationPyCountry) ... skipped 'pycountry module required to test pycountry Localization'
test_language_compare (tests.test_localization.TestLocalizationPyCountry) ... skipped 'pycountry module required to test pycountry Localization'
test_not_equivalent (tests.test_localization.TestLocalizationPyCountry) ... skipped 'pycountry module required to test pycountry Localization'
test_pycountry (tests.test_localization.TestLocalizationPyCountry) ... skipped 'pycountry module required to test pycountry Localization'
test_can_handle_url (tests.test_plugin_streamme.TestPluginStreamMe) ... ok

----------------------------------------------------------------------
Ran 517 tests in 10.184s

OK (skipped=20)
```
