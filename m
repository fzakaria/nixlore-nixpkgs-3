From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] include-what-you-use: 0.8 -> 0.10
Date: Wed, 26 Sep 2018 19:13:56 +0000
Message-ID: <47403.c424836358@nixpkgs.nixlore.dev>
In-Reply-To: <47403@nixpkgs.nixlore.dev>
References: <47403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47403#issuecomment-424836358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47403&attempt_id=347688cb-a053-4b00-9f98-1a80772b10ec)

Attempted: include-what-you-use

Partial log (click to expand)
```
-- Installing: /nix/store/g2gjfpx0dvah7zvya1wwjihj711z8n1j-include-what-you-use-0.10/share/include-what-you-use/qt5_4.imp
-- Installing: /nix/store/g2gjfpx0dvah7zvya1wwjihj711z8n1j-include-what-you-use-0.10/share/include-what-you-use/stl.c.headers.imp
-- Installing: /nix/store/g2gjfpx0dvah7zvya1wwjihj711z8n1j-include-what-you-use-0.10/share/include-what-you-use/third_party.imp
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2gjfpx0dvah7zvya1wwjihj711z8n1j-include-what-you-use-0.10/bin
patching script interpreter paths in /nix/store/g2gjfpx0dvah7zvya1wwjihj711z8n1j-include-what-you-use-0.10
/nix/store/g2gjfpx0dvah7zvya1wwjihj711z8n1j-include-what-you-use-0.10/bin/iwyu_tool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/n1l7rs42a8idw195kqsw0slsg1pbmh17-python-2.7.15/bin/python"
/nix/store/g2gjfpx0dvah7zvya1wwjihj711z8n1j-include-what-you-use-0.10/bin/fix_includes.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/n1l7rs42a8idw195kqsw0slsg1pbmh17-python-2.7.15/bin/python"
/nix/store/g2gjfpx0dvah7zvya1wwjihj711z8n1j-include-what-you-use-0.10
```
