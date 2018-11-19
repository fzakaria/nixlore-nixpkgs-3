From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: 1.5.2 -> 1.5.3
Date: Mon, 19 Nov 2018 04:11:49 +0000
Message-ID: <50666.c439766372@nixpkgs.nixlore.dev>
In-Reply-To: <50666@nixpkgs.nixlore.dev>
References: <50666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50666#issuecomment-439766372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50666&attempt_id=ed6eaa58-1b80-431c-ad78-07bcc4777452)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i7f6q7kllf7wazyihgsn570i974l3dlr-epoxy-1.5.3/lib
patching script interpreter paths in /nix/store/i7f6q7kllf7wazyihgsn570i974l3dlr-epoxy-1.5.3
checking for references to /build in /nix/store/i7f6q7kllf7wazyihgsn570i974l3dlr-epoxy-1.5.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/2aj9cwsl29fdv0v9pr2k75vafw41y57k-epoxy-1.5.3-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2aj9cwsl29fdv0v9pr2k75vafw41y57k-epoxy-1.5.3-dev/lib
patching script interpreter paths in /nix/store/2aj9cwsl29fdv0v9pr2k75vafw41y57k-epoxy-1.5.3-dev
checking for references to /build in /nix/store/2aj9cwsl29fdv0v9pr2k75vafw41y57k-epoxy-1.5.3-dev...
/nix/store/i7f6q7kllf7wazyihgsn570i974l3dlr-epoxy-1.5.3
```
