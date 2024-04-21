From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create virtual ip
Date: Sun, 21 Apr 2024 13:50:42 +0000
Message-ID: <10909.c2068051540@nixpkgs.nixlore.dev>
In-Reply-To: <10909@nixpkgs.nixlore.dev>
References: <10909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10909#issuecomment-2068051540
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/10909#issuecomment-375982216

This doesn't work with DHCP and firewall rules, like opening a port only on a specific ip address also doesn't work.

macvlan like suggested by https://github.com/NixOS/nixpkgs/issues/10909#issuecomment-1009554439 worked for me though
