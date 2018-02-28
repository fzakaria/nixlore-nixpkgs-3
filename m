From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 1.9.0 -> 2.0.4
Date: Wed, 28 Feb 2018 18:12:29 +0000
Message-ID: <36087.c369330617@nixpkgs.nixlore.dev>
In-Reply-To: <36087@nixpkgs.nixlore.dev>
References: <36087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36087#issuecomment-369330617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36087&attempt_id=cba44bd4-c1d5-4460-ac16-5bfae575ffdd)

Partial log (click to expand)
```
Waf: Leaving directory `/build/waf-2.0.4/build'
'build' finished successfully (11.155s)
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x0kak0jg3xzpvan2lmc66m2n8hm4f7i6-waf-2.0.4
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/x0kak0jg3xzpvan2lmc66m2n8hm4f7i6-waf-2.0.4
/nix/store/x0kak0jg3xzpvan2lmc66m2n8hm4f7i6-waf-2.0.4: interpreter directive changed from "/usr/bin/env python" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python"
checking for references to /build in /nix/store/x0kak0jg3xzpvan2lmc66m2n8hm4f7i6-waf-2.0.4...
/nix/store/x0kak0jg3xzpvan2lmc66m2n8hm4f7i6-waf-2.0.4
```
