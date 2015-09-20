From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 09:42:18 +0000
Message-ID: <9948.c141766195@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141766195
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm trying that and it's not working. I've cloned nixpkgs, ensured they have the changes, and run `sudo nixos-rebuild -I /home/aaronlevin/dev/oss/nixpkgs/pkgs switch` and it failed. I also tried `/home/aaronlevin/oss/nixpkgs`, same error.
