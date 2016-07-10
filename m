From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 18:09:54 +0000
Message-ID: <16807.c231602550@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231602550
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny I g2g now, but if you do make a PR with what you have, I'll be glad to assist with the secret key stuff. I can just rename/rebase this to discuss refactors separately. For now the big long bootstrap chains and current way coincide, and I'll probably scale this back to just move the bootstrapping out of all-packages.nix but ditch explicit version names and source-for-ever approach anways :).
