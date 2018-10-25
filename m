From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-index: backport version bump and build fix
Date: Thu, 25 Oct 2018 16:35:20 +0000
Message-ID: <49109.c433120672@nixpkgs.nixlore.dev>
In-Reply-To: <49109@nixpkgs.nixlore.dev>
References: <49109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49109#issuecomment-433120672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49109&attempt_id=3a646aa1-a568-4fd6-a71c-d22937202b30)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mqn1wclhd8sd35134n40bppmi9dq45cj-nix-index-0.1.2
shrinking /nix/store/mqn1wclhd8sd35134n40bppmi9dq45cj-nix-index-0.1.2/bin/nix-locate
shrinking /nix/store/mqn1wclhd8sd35134n40bppmi9dq45cj-nix-index-0.1.2/bin/nix-index
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqn1wclhd8sd35134n40bppmi9dq45cj-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/mqn1wclhd8sd35134n40bppmi9dq45cj-nix-index-0.1.2
/nix/store/mqn1wclhd8sd35134n40bppmi9dq45cj-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mqn1wclhd8sd35134n40bppmi9dq45cj-nix-index-0.1.2...
/nix/store/mqn1wclhd8sd35134n40bppmi9dq45cj-nix-index-0.1.2
```
