From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports_shutil_get_terminal_size: 1.0 -> 2018-06-30
Date: Mon, 02 Jul 2018 15:52:16 +0000
Message-ID: <42840.c401850284@nixpkgs.nixlore.dev>
In-Reply-To: <42840@nixpkgs.nixlore.dev>
References: <42840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42840#issuecomment-401850284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42840&attempt_id=b0352a85-f9c0-41b7-856c-e06e1aefb79c)

The following builds were skipped because they don't evaluate on x86_64-linux: python2.backports_shutil_get_terminal_size, python3.backports_shutil_get_terminal_size

Partial log (click to expand)
```
Cannot nix-instantiate `python2.backports_shutil_get_terminal_size' because:
error: attribute 'backports_shutil_get_terminal_size' in selection path 'python2.backports_shutil_get_terminal_size' not found

Cannot nix-instantiate `python3.backports_shutil_get_terminal_size' because:
error: attribute 'backports_shutil_get_terminal_size' in selection path 'python3.backports_shutil_get_terminal_size' not found

```
