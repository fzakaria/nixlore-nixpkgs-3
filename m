From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cedille: init at v1.0.0
Date: Sun, 14 Oct 2018 18:01:25 +0000
Message-ID: <48288.c429647785@nixpkgs.nixlore.dev>
In-Reply-To: <48288@nixpkgs.nixlore.dev>
References: <48288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48288#issuecomment-429647785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48288&attempt_id=6dfacd8c-8b50-4a33-be33-08452f52dbc7)

Attempted: cedille

Partial log (click to expand)
```
mv src/main cedille
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hhbys81xvj0fsxz4gi4v8kf09mq06cp4-cedille-1.0.0
shrinking /nix/store/hhbys81xvj0fsxz4gi4v8kf09mq06cp4-cedille-1.0.0/bin/cedille
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhbys81xvj0fsxz4gi4v8kf09mq06cp4-cedille-1.0.0/bin
patching script interpreter paths in /nix/store/hhbys81xvj0fsxz4gi4v8kf09mq06cp4-cedille-1.0.0
checking for references to /build in /nix/store/hhbys81xvj0fsxz4gi4v8kf09mq06cp4-cedille-1.0.0...
/nix/store/hhbys81xvj0fsxz4gi4v8kf09mq06cp4-cedille-1.0.0
```
