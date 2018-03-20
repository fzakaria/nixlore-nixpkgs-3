From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swap not taken into account during a nixos-rebuild switch
Date: Tue, 20 Mar 2018 09:15:36 +0000
Message-ID: <37417.c374526345@nixpkgs.nixlore.dev>
In-Reply-To: <37417@nixpkgs.nixlore.dev>
References: <37417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37417#issuecomment-374526345
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for failure as I noticed was that /dev was full. Changing boot.devSize manually fixed it.
