From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise doesn't run in a container of *any* host
Date: Mon, 24 Jun 2019 06:07:37 +0000
Message-ID: <63578.c504871101@nixpkgs.nixlore.dev>
In-Reply-To: <63578@nixpkgs.nixlore.dev>
References: <63578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63578#issuecomment-504871101
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the whole idea of containers, that they don't change? Having something change during runtime seems like a terrible idea. If you want to dedup, shouldn't that be done at the time of container creation?
