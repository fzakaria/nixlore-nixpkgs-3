From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exwm: allow custom Emacs load script
Date: Wed, 13 May 2020 15:27:50 +0000
Message-ID: <62104.c628066683@nixpkgs.nixlore.dev>
In-Reply-To: <62104@nixpkgs.nixlore.dev>
References: <62104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62104#issuecomment-628066683
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am at the moment struggling to get a system tray running with EXWM on NixOS (any hints/alternatives appreciated).

This PR would solve my problems elegantly, since the [EXWM docs](https://wiki.archlinux.org/index.php/EXWM#System_tray) say, one should require the exwm-system-tray **before** exwm itself.

I'd appreciate a merge
