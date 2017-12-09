From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Sat, 09 Dec 2017 13:30:03 +0000
Message-ID: <32405.c350466672@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-350466672
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built a vm with your config and I couldn't find cifs-utils in the nix store.
It probably means it's a dependency of something related to the live CD configuration.
