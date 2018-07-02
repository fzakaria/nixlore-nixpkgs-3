From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports_shutil_get_terminal_size: 1.0 -> 2018-06-30
Date: Mon, 02 Jul 2018 15:52:10 +0000
Message-ID: <42840.c401850261@nixpkgs.nixlore.dev>
In-Reply-To: <42840@nixpkgs.nixlore.dev>
References: <42840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42840#issuecomment-401850261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42840&attempt_id=8e1eb9d9-9cb8-49df-9142-723c95cefdf2)

The following builds were skipped because they don't evaluate on aarch64-linux: python2.backports_shutil_get_terminal_size, python3.backports_shutil_get_terminal_size

Partial log (click to expand)
```
Cannot nix-instantiate `python2.backports_shutil_get_terminal_size' because:
error: attribute 'backports_shutil_get_terminal_size' in selection path 'python2.backports_shutil_get_terminal_size' not found

Cannot nix-instantiate `python3.backports_shutil_get_terminal_size' because:
error: attribute 'backports_shutil_get_terminal_size' in selection path 'python3.backports_shutil_get_terminal_size' not found

```
