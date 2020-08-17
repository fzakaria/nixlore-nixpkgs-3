From: "dps-910" <dps-910@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: init at 2020-03-05
Date: Mon, 17 Aug 2020 15:46:48 +0000
Message-ID: <82032.c674958914@nixpkgs.nixlore.dev>
In-Reply-To: <82032@nixpkgs.nixlore.dev>
References: <82032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82032#issuecomment-674958914
X-GitHub-Login: dps-910
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The unstable channel is not actually used. Run as root:
> 
> ```
> # nix-channel --remove nixos
> # nix-channel --remove nixos-unstable
> # nix-channel --add https://nixos.org/channels/nixos-unstable nixos
> ```

That has worked! Thanks :D
