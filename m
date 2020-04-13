From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3mux: init at 0.2.0
Date: Mon, 13 Apr 2020 21:49:04 +0000
Message-ID: <85141.c613114632@nixpkgs.nixlore.dev>
In-Reply-To: <85141@nixpkgs.nixlore.dev>
References: <85141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85141#issuecomment-613114632
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjanse Great, thanks for letting me know! Yes, using `buildGoModule` is much better, as we don't need to maintain separate `deps.nix` file. I'll do that :)
