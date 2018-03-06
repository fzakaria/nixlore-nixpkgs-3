From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 9.6.1 -> 9.7.1
Date: Tue, 06 Mar 2018 14:30:49 +0000
Message-ID: <36373.c370799218@nixpkgs.nixlore.dev>
In-Reply-To: <36373@nixpkgs.nixlore.dev>
References: <36373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36373#issuecomment-370799218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36373&attempt_id=433e1229-f836-4a20-bf4a-12b732b10414)

Partial log (click to expand)
```
│              Try running with sudo or get access              │
│             to the local update config store via              │
│ sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config │
└───────────────────────────────────────────────────────────────┘
post-installation fixup
gzipping man pages under /nix/store/97j38rm8pksnydc7shmciqjindlmmwpf-nodejs-9.7.1/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/97j38rm8pksnydc7shmciqjindlmmwpf-nodejs-9.7.1/lib  /nix/store/97j38rm8pksnydc7shmciqjindlmmwpf-nodejs-9.7.1/bin
patching script interpreter paths in /nix/store/97j38rm8pksnydc7shmciqjindlmmwpf-nodejs-9.7.1
/nix/store/97j38rm8pksnydc7shmciqjindlmmwpf-nodejs-9.7.1
```
