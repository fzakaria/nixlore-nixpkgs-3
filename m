From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Wed, 09 Aug 2023 08:46:09 +0000
Message-ID: <17879.c1670920982@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-1670920982
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The webserver is by default on port 8080, that's the reason why I used caddy in my config, see line 27: https://github.com/drupol/nixos-x260/blob/17393d655712f5a01175a910ae4e553a49c20510/hosts/nixos/guacamole.nix#L27
> 
> I guess you just have to access http://127.0.0.1:8080/

Ok, now that makes sense... I always tried port 4822 :)
