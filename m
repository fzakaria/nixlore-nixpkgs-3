From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New `nixos` executable
Date: Thu, 17 Jan 2019 16:55:12 +0000
Message-ID: <54188.c455246593@nixpkgs.nixlore.dev>
In-Reply-To: <54188@nixpkgs.nixlore.dev>
References: <54188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54188#issuecomment-455246593
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good!

`nixos config --edit` could open config in default $EDITOR and later open browser with interactive editor.

>commit to Git by default on each rebuild, warns on used .nix files outside of git repo

So should `/etc/nixos/` be a git repo? Could be an option for users that don't care.

I have my config in `/root/nixos-config` and symlink config to `/etc/nixos/configuration.nix`.

I want to commit **after** a rebuild was sucessfull. Often i need multiple tries.

An option to not commit would be enough for me.
