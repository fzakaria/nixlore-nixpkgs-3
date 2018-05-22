From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: bump version and limit platforms
Date: Tue, 22 May 2018 00:43:51 +0000
Message-ID: <40902.c390827531@nixpkgs.nixlore.dev>
In-Reply-To: <40902@nixpkgs.nixlore.dev>
References: <40902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40902#issuecomment-390827531
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there seems to be [some work going on for netbsd](https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/bsd/netbsd) by @matthewbauer  (but no idea if it runs or not).

@zx2c4 do you want to add yourself as maintainer for `wireguard`, `wireguard-go` and `wireguard-tools`? In that way, you should get notified if PRs touch these, or if there are breakages on the hydra builds :-)
