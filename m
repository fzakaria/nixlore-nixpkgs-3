From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add consoleMode option
Date: Tue, 03 Jul 2018 12:37:31 +0000
Message-ID: <42877.c402141148@nixpkgs.nixlore.dev>
In-Reply-To: <42877@nixpkgs.nixlore.dev>
References: <42877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42877#issuecomment-402141148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42877&attempt_id=599e4ad3-d4f4-4639-890d-bb8aa3e43f1a)

The following builds were skipped because they don't evaluate on x86_64-darwin: installer.simpleUefiSystemdBoot

Partial log (click to expand)
```
Cannot nix-instantiate `installer.simpleUefiSystemdBoot' because:
[31;1merror:[0m attribute 'installer' in selection path 'installer.simpleUefiSystemdBoot' not found

```
