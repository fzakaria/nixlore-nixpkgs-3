From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.2.1 -> 5.2.2
Date: Mon, 15 Oct 2018 01:02:00 +0000
Message-ID: <48441.c429679450@nixpkgs.nixlore.dev>
In-Reply-To: <48441@nixpkgs.nixlore.dev>
References: <48441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48441#issuecomment-429679450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48441&attempt_id=cc36421a-872c-484f-8d0e-5525669e2f61)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v2266i9vqrgvfiysicpiw6i9pc3nfhh7-dbeaver-ce-5.2.2
shrinking /nix/store/v2266i9vqrgvfiysicpiw6i9pc3nfhh7-dbeaver-ce-5.2.2/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/v2266i9vqrgvfiysicpiw6i9pc3nfhh7-dbeaver-ce-5.2.2/dbeaver/dbeaver
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2266i9vqrgvfiysicpiw6i9pc3nfhh7-dbeaver-ce-5.2.2/bin
patching script interpreter paths in /nix/store/v2266i9vqrgvfiysicpiw6i9pc3nfhh7-dbeaver-ce-5.2.2
checking for references to /build in /nix/store/v2266i9vqrgvfiysicpiw6i9pc3nfhh7-dbeaver-ce-5.2.2...
/nix/store/v2266i9vqrgvfiysicpiw6i9pc3nfhh7-dbeaver-ce-5.2.2
```
