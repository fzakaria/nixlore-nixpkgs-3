From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Profiles do not work as documented
Date: Sun, 17 Jul 2016 14:51:18 +0000
Message-ID: <17018.c233185676@nixpkgs.nixlore.dev>
In-Reply-To: <17018@nixpkgs.nixlore.dev>
References: <17018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17018#issuecomment-233185676
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does your user have write permission into the requested profile files? Normal user would _not_ have it in your particular command.

With `-p /nix/var/nix/profiles/per-user/$USER/other-profile` it works for me fine. Let's keep #17017 open instead, as the documentation isn't good about this.
