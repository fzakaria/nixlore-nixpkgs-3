From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Mon, 15 Apr 2019 16:05:18 +0000
Message-ID: <59368.c483315442@nixpkgs.nixlore.dev>
In-Reply-To: <59368@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#issuecomment-483315442
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm since it happens at *build time* no, ofborg doesn't build untrusted inputs automatically, only evals untrusted inputs automatically.
