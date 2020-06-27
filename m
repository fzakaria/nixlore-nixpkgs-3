From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel.nix: ensure same kernel is used
Date: Sat, 27 Jun 2020 16:47:44 +0000
Message-ID: <87856.c650584871@nixpkgs.nixlore.dev>
In-Reply-To: <87856@nixpkgs.nixlore.dev>
References: <87856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87856#issuecomment-650584871
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah a better fix would probably be fixing the `extend` override, but I'm not sure it works.
