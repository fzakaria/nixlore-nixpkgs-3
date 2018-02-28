From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 1.9.0 -> 2.0.4
Date: Wed, 28 Feb 2018 05:26:17 +0000
Message-ID: <36087.c369125792@nixpkgs.nixlore.dev>
In-Reply-To: <36087@nixpkgs.nixlore.dev>
References: <36087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36087#issuecomment-369125792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36087&attempt_id=d3692732-0186-4cef-ad9b-4c792ce6be7c)

Partial log (click to expand)
```
   adding waflib/extras/compat15.py as waflib/extras/compat15.py
Waf: Leaving directory `/tmp/nix-build-waf-2.0.4.drv-0/waf-2.0.4/build'
'build' finished successfully (0.592s)
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dr6xvrw483jr5vgznwpjj0hxx3jq86ha-waf-2.0.4
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dr6xvrw483jr5vgznwpjj0hxx3jq86ha-waf-2.0.4
/nix/store/dr6xvrw483jr5vgznwpjj0hxx3jq86ha-waf-2.0.4: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-waf-2.0.4.drv-0 in /nix/store/dr6xvrw483jr5vgznwpjj0hxx3jq86ha-waf-2.0.4...
```
