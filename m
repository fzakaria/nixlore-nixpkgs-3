From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pazi: init
Date: Sat, 27 Apr 2019 15:11:00 +0000
Message-ID: <60324.c487293840@nixpkgs.nixlore.dev>
In-Reply-To: <60324@nixpkgs.nixlore.dev>
References: <60324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60324#issuecomment-487293840
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes get rid of the module, other programs provide completion without the module, some package paths are already looked for by the shell ($out/share/zsh/site-functions/ for zsh for instance).
