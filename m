From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add consoleMode option
Date: Tue, 03 Jul 2018 12:37:34 +0000
Message-ID: <42877.c402141168@nixpkgs.nixlore.dev>
In-Reply-To: <42877@nixpkgs.nixlore.dev>
References: <42877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42877#issuecomment-402141168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42877&attempt_id=81968bad-a072-4937-8636-c589352b829f)

The following builds were skipped because they don't evaluate on aarch64-linux: installer.simpleUefiSystemdBoot

Partial log (click to expand)
```
Cannot nix-instantiate `installer.simpleUefiSystemdBoot' because:
error: attribute 'installer' in selection path 'installer.simpleUefiSystemdBoot' not found

```
