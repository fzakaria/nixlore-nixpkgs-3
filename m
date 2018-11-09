From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: 2.6.2 -> 2.8.1
Date: Fri, 09 Nov 2018 20:54:41 +0000
Message-ID: <50065.c437492161@nixpkgs.nixlore.dev>
In-Reply-To: <50065@nixpkgs.nixlore.dev>
References: <50065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50065#issuecomment-437492161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50065&attempt_id=34d2b654-0685-494b-b506-40809848e962)

Attempted: libqalculate

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ynr6qvkjzzb8wx20j6mjjy681yqqpclp-libqalculate-2.8.1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ynr6qvkjzzb8wx20j6mjjy681yqqpclp-libqalculate-2.8.1-dev/lib
patching script interpreter paths in /nix/store/ynr6qvkjzzb8wx20j6mjjy681yqqpclp-libqalculate-2.8.1-dev
checking for references to /build in /nix/store/ynr6qvkjzzb8wx20j6mjjy681yqqpclp-libqalculate-2.8.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/qjsv10mri5wm0bqmgd7nvl4hkldr27wy-libqalculate-2.8.1-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qjsv10mri5wm0bqmgd7nvl4hkldr27wy-libqalculate-2.8.1-doc
checking for references to /build in /nix/store/qjsv10mri5wm0bqmgd7nvl4hkldr27wy-libqalculate-2.8.1-doc...
/nix/store/wdjjd4n261lhwd0bzgzm08zcjjinhgzd-libqalculate-2.8.1
```
