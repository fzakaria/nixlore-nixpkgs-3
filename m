From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dwarf Fortress refactors
Date: Sat, 01 Jun 2019 21:39:26 +0000
Message-ID: <43085.c497979506@nixpkgs.nixlore.dev>
In-Reply-To: <43085@nixpkgs.nixlore.dev>
References: <43085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43085#issuecomment-497979506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-shell maintainers/scripts/update.nix --argstr path dwarf-fortress` does not work:

```
/nix/store/2knjz3r0cj05j6714jgmzhclrri4canp-update.sh: line 41: $(dirname "$0")/game.json: No such file or directory
/nix/store/2knjz3r0cj05j6714jgmzhclrri4canp-update.sh: line 42: $(dirname "$0")/game.json: Read-only file system
```

see https://github.com/NixOS/nixpkgs/issues/61935#issue-447446285
