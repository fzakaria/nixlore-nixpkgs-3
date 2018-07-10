From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofer: init at 1.3.2
Date: Tue, 10 Jul 2018 21:05:41 +0000
Message-ID: <43248.c403965689@nixpkgs.nixlore.dev>
In-Reply-To: <43248@nixpkgs.nixlore.dev>
References: <43248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43248#issuecomment-403965689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43248&attempt_id=f782ffdd-97b1-4181-80d7-e6f53776cb14)

Attempted: spoofer, spoofer-gui

Partial log (click to expand)
```
shrinking /nix/store/02sjwdhy5bk5iak5cy17bxf41jgg86fv-spoofer-1.3.2/bin/spoofer-scheduler
shrinking /nix/store/02sjwdhy5bk5iak5cy17bxf41jgg86fv-spoofer-1.3.2/bin/spoofer-cli
shrinking /nix/store/02sjwdhy5bk5iak5cy17bxf41jgg86fv-spoofer-1.3.2/bin/spoofer-prober
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/02sjwdhy5bk5iak5cy17bxf41jgg86fv-spoofer-1.3.2/bin
patching script interpreter paths in /nix/store/02sjwdhy5bk5iak5cy17bxf41jgg86fv-spoofer-1.3.2
checking for references to /build in /nix/store/02sjwdhy5bk5iak5cy17bxf41jgg86fv-spoofer-1.3.2...
postPatchMkspecs
/nix/store/2rn1g8qw4nk4acjw3b0claqsdryy3k3r-spoofer-1.3.2
/nix/store/02sjwdhy5bk5iak5cy17bxf41jgg86fv-spoofer-1.3.2
```
