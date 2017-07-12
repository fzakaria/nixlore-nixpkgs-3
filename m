From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK themes and icons can be selected, but not loading.
Date: Wed, 12 Jul 2017 10:25:49 +0000
Message-ID: <13537.c314720959@nixpkgs.nixlore.dev>
In-Reply-To: <13537@nixpkgs.nixlore.dev>
References: <13537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13537#issuecomment-314720959
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nobabs27 you may have to symlink `~/.nix-profile/share/themes` to `~/.themes` to have them shown in `lxappearance` but they won't be applied anyway.
