From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: pptp in NetworkManager requires kernel module nf_conntrack_pptp, which is not present by default
Date: Fri, 20 Apr 2018 12:58:10 +0000
Message-ID: <30756.c383087524@nixpkgs.nixlore.dev>
In-Reply-To: <30756@nixpkgs.nixlore.dev>
References: <30756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30756#issuecomment-383087524
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timon37 as written above, having a nixos vm test with a a server/client setup, would help ensuring it works. You can peek into [`nixos/tests/`](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests) for some inspiration, for example [`flannel.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/flannel.nix).
