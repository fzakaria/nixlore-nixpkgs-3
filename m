From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: doc: implement #12542
Date: Mon, 24 Sep 2018 19:30:17 +0000
Message-ID: <46193.c424096414@nixpkgs.nixlore.dev>
In-Reply-To: <46193@nixpkgs.nixlore.dev>
References: <46193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46193#issuecomment-424096414
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please show the output of `grep nixosManual configuration.nix` (and/or all equivalent files).

It looks like you have `services.nixosManual.enable` disabled but `services.nixosManual.showManual` enabled and the new `assert` gets computed too late for some reason.
