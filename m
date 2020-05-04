From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellFor with callCabal2nix puts all the package's src into the store instead of just package.yaml
Date: Mon, 04 May 2020 17:41:08 +0000
Message-ID: <86775.c623604877@nixpkgs.nixlore.dev>
In-Reply-To: <86775@nixpkgs.nixlore.dev>
References: <86775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86775#issuecomment-623604877
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 This is an eval-time add-to-store that's the problem, right? It seems hard to see how the derivation reference more stuff when the reference removed, right?
