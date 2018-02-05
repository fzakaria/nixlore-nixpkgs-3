From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Mon, 05 Feb 2018 06:18:46 +0000
Message-ID: <34467.c362991863@nixpkgs.nixlore.dev>
In-Reply-To: <34467@nixpkgs.nixlore.dev>
References: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467#issuecomment-362991863
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @rnhmjoj.

@magnetophon, try checking all zsh config files listed on [the ArchWiki zsh page](https://wiki.archlinux.org/index.php/zsh#Startup.2FShutdown_files), and the files that they source. The list was written for Arch Linux but also applies to NixOS.

Also, by default, things should work without needing to set the `VISUAL` variable.
