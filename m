From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Thu, 06 Oct 2016 15:47:36 +0000
Message-ID: <19081.c252003927@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-252003927
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks for the feedback, i'll file a pr for the fontconfig update
@DamienCassou i just tried to reproduce:
- set `services.emacs.enable = true;` in `configuration.nix`
- rebuild
- `systemctl --user start emacs`
- `emacsclient -c ~/.bashrc`

and emacs opens and shows the file just fine...
