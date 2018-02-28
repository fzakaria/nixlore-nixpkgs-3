From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.1.0 -> 6.1.5
Date: Wed, 28 Feb 2018 10:12:35 +0000
Message-ID: <36015.c369191731@nixpkgs.nixlore.dev>
In-Reply-To: <36015@nixpkgs.nixlore.dev>
References: <36015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36015#issuecomment-369191731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36015&attempt_id=43a5f97c-1dbd-4db4-a675-b564faef01c1)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q8sjx62y4q020rbkgyws5g0llv4jnnvv-seafile-client-6.1.5
shrinking /nix/store/q8sjx62y4q020rbkgyws5g0llv4jnnvv-seafile-client-6.1.5/bin/.seafile-applet-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q8sjx62y4q020rbkgyws5g0llv4jnnvv-seafile-client-6.1.5/bin 
patching script interpreter paths in /nix/store/q8sjx62y4q020rbkgyws5g0llv4jnnvv-seafile-client-6.1.5
checking for references to /tmp/nix-build-seafile-client-6.1.5.drv-0 in /nix/store/q8sjx62y4q020rbkgyws5g0llv4jnnvv-seafile-client-6.1.5...
postPatchMkspecs
postPatchMkspecs
/nix/store/q8sjx62y4q020rbkgyws5g0llv4jnnvv-seafile-client-6.1.5
```
