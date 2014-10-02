From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Apple command-line tools
Date: Thu, 02 Oct 2014 02:00:37 +0000
Message-ID: <4365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4365
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should add a sensible "SDK" and precompiled command-line tools from ADC, possibly suitable for bootstrapping nix on darwin someday. You'll need to configure an `adc_user` and `adc_pass` to download it. Even if we don't use the binary tools for bootstrapping, having the SDK in the store will be quite valuable when automating calls to `xcodebuild`, which will be necessary for building all sorts of nice packages from opensource.apple.com.

@shlevy, wanna check it out?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4365
base-commit: fa910f2f74683f3f03ad5f96947e4fbeb8972a2f
