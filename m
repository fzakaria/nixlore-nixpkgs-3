From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install systemctl service on nixos
Date: Sat, 05 Oct 2019 12:43:21 +0000
Message-ID: <70437.c538646618@nixpkgs.nixlore.dev>
In-Reply-To: <70437@nixpkgs.nixlore.dev>
References: <70437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70437#issuecomment-538646618
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.service` files from derivations can be added using [`systemd.packages`](https://nixos.org/nixos/options.html#systemd.packages) as well.
