From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumWrapper : Flash not found, garbage collected?
Date: Fri, 19 Dec 2014 17:51:53 +0000
Message-ID: <5355.c67672105@nixpkgs.nixlore.dev>
In-Reply-To: <5355@nixpkgs.nixlore.dev>
References: <5355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5355#issuecomment-67672105
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I had this problem too, try running "nix-channel --update" as root (I used "nixos-rebuild --upgrade dry-run" which fixed this for me, should be equivalent I think), but I have no idea why the flash player was downloaded at channel-update for me, or in fact why is it garbage collected.
