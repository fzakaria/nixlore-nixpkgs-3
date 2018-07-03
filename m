From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add consoleMode option
Date: Tue, 03 Jul 2018 12:37:40 +0000
Message-ID: <42877.c402141196@nixpkgs.nixlore.dev>
In-Reply-To: <42877@nixpkgs.nixlore.dev>
References: <42877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42877#issuecomment-402141196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42877&attempt_id=386a9ce4-302e-4959-bef7-762294e24889)

The following builds were skipped because they don't evaluate on x86_64-linux: installer.simpleUefiSystemdBoot

Partial log (click to expand)
```
Cannot nix-instantiate `installer.simpleUefiSystemdBoot' because:
error: attribute 'installer' in selection path 'installer.simpleUefiSystemdBoot' not found

```
