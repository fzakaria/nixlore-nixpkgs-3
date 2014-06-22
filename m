From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FAILED: nixos-rebuild -I nixpkgs=/etc/nixos/nixpkgs switch
Date: Sun, 22 Jun 2014 16:06:44 +0000
Message-ID: <3027.c46784967@nixpkgs.nixlore.dev>
In-Reply-To: <3027@nixpkgs.nixlore.dev>
References: <3027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3027#issuecomment-46784967
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue, `timedir` was deprecated  ... PR en route.
