From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nheko (qt app) doesn't launch under Wayland
Date: Mon, 13 May 2019 20:24:43 +0000
Message-ID: <61467.c491972656@nixpkgs.nixlore.dev>
In-Reply-To: <61467@nixpkgs.nixlore.dev>
References: <61467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61467#issuecomment-491972656
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `qt5.qtwayland` to `environment.systemPackages` seems to resolve the issue.

Can we make this easier/more intuitive for our Wayland users?
