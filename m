From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.1.0 -> 6.1.5
Date: Wed, 28 Feb 2018 04:13:20 +0000
Message-ID: <36015.c369115928@nixpkgs.nixlore.dev>
In-Reply-To: <36015@nixpkgs.nixlore.dev>
References: <36015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36015#issuecomment-369115928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36015&attempt_id=8d0a3062-1f7f-49cf-bdf1-a28005c29ff0)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7y211zn1irykpjfgf8n38vbhh57xgaq2-seafile-client-6.1.5
shrinking /nix/store/7y211zn1irykpjfgf8n38vbhh57xgaq2-seafile-client-6.1.5/bin/.seafile-applet-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7y211zn1irykpjfgf8n38vbhh57xgaq2-seafile-client-6.1.5/bin 
patching script interpreter paths in /nix/store/7y211zn1irykpjfgf8n38vbhh57xgaq2-seafile-client-6.1.5
checking for references to /tmp/nix-build-seafile-client-6.1.5.drv-0 in /nix/store/7y211zn1irykpjfgf8n38vbhh57xgaq2-seafile-client-6.1.5...
postPatchMkspecs
postPatchMkspecs
/nix/store/7y211zn1irykpjfgf8n38vbhh57xgaq2-seafile-client-6.1.5
```
