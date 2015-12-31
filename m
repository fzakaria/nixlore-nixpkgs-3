From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb build failed on darwin
Date: Thu, 31 Dec 2015 21:29:25 +0000
Message-ID: <11863.c168250693@nixpkgs.nixlore.dev>
In-Reply-To: <11863@nixpkgs.nixlore.dev>
References: <11863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11863#issuecomment-168250693
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that looks like it's just `nix-env` failing due to both of mariadb's outputs containing `mysql_config`. @wkennington, you know what's up? That doesn't seem darwin-specific.
