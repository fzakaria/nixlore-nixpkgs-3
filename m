From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: 3.4.3 -> 3.6.1
Date: Sat, 14 Jul 2018 12:44:22 +0000
Message-ID: <43430.c405021477@nixpkgs.nixlore.dev>
In-Reply-To: <43430@nixpkgs.nixlore.dev>
References: <43430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43430#issuecomment-405021477
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing build was hex2nix itself and I've now worked around that by pinning its dependencies in the `patchPhase`. `nox-review` is now happy with this PR!

@xeji This isn't WIP anymore, can you remove the label?
