From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: guile depends on gcc
Date: Mon, 13 Feb 2017 23:40:25 +0000
Message-ID: <22757.c279560011@nixpkgs.nixlore.dev>
In-Reply-To: <22757@nixpkgs.nixlore.dev>
References: <22757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22757#issuecomment-279560011
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I staged a conservative fix for this.  I don't dare picking such things to 16.09, as they're potentially destabilizing.
