From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Sat, 18 Feb 2017 22:20:51 +0000
Message-ID: <22948.c280879531@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-280879531
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try again with the current master, I've merged a systemd patch fixing docker and lxc.
