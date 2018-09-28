From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport 18.09: ocamlPackages.cohttp: 1.0.2 -> 1.1.1
Date: Fri, 28 Sep 2018 06:57:58 +0000
Message-ID: <47311.c425340986@nixpkgs.nixlore.dev>
In-Reply-To: <47311@nixpkgs.nixlore.dev>
References: <47311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47311#issuecomment-425340986
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I completely naively opened a PR with a cherry-pick of your previous commit. It would appear that this won't work without at least the `jbuilder 1.0.1 -> dune 1.1.1` change, and that seems like a less obvious candidate for backporting.
