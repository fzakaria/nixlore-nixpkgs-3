From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with error: path '/nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16' is not valid
Date: Mon, 22 Jan 2018 14:47:35 +0000
Message-ID: <33990.c359444513@nixpkgs.nixlore.dev>
In-Reply-To: <33990@nixpkgs.nixlore.dev>
References: <33990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33990#issuecomment-359444513
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gbuisson your NIX_PATH entry for nixos is incorrect. Did you do `export NIX_PATH=nixpkgs=$PWD:nixos=$PWD/nixos` as written in my instructions? Using `-f '<nixpkgs/nixos>'` instead of `-f '<nixos>'` should also work.
