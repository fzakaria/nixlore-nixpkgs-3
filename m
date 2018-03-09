From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.151 -> 0.8.716
Date: Fri, 09 Mar 2018 04:30:21 +0000
Message-ID: <36601.c371710493@nixpkgs.nixlore.dev>
In-Reply-To: <36601@nixpkgs.nixlore.dev>
References: <36601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36601#issuecomment-371710493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36601&attempt_id=915bbf8c-acb1-4493-966a-330ffbc9a3e0)

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1nimbmsqscx2g4cn1zq3cs6sp9swizf1-jackett-0.8.716/bin
patching script interpreter paths in /nix/store/1nimbmsqscx2g4cn1zq3cs6sp9swizf1-jackett-0.8.716
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/1nimbmsqscx2g4cn1zq3cs6sp9swizf1-jackett-0.8.716/share/jackett-0.8.716/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/1nimbmsqscx2g4cn1zq3cs6sp9swizf1-jackett-0.8.716
```
