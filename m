From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: fix cross make-fonts-cache & make-fonts-config
Date: Fri, 07 Dec 2018 12:03:07 +0000
Message-ID: <51601.c445212558@nixpkgs.nixlore.dev>
In-Reply-To: <51601@nixpkgs.nixlore.dev>
References: <51601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51601#issuecomment-445212558
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better fix could be passing the right argument in `nixos/modules/config/fonts/fontconfig-penultimate.nix` and `nixos/modules/config/fonts/fontconfig.nix`.
