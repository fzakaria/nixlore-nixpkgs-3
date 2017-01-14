From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: init at 1.4
Date: Sat, 14 Jan 2017 10:42:56 +0000
Message-ID: <21870.c272616204@nixpkgs.nixlore.dev>
In-Reply-To: <21870@nixpkgs.nixlore.dev>
References: <21870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21870#issuecomment-272616204
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick: I wonder if *gdm* might be too ambiguous name; in particular, around Linux packaging this name tends to be mostly associated with gnome display manager &ndash; and we use the name as well:
```
nix-repl> gnome3.gdm.name
"gdm-3.22.0"
```
