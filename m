From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Disallow references to nativeBuildInputs
Date: Tue, 30 Oct 2018 02:08:36 +0000
Message-ID: <49417.c434145804@nixpkgs.nixlore.dev>
In-Reply-To: <49417@nixpkgs.nixlore.dev>
References: <49417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49417#issuecomment-434145804
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I support this idea, but it seems nix has problems with disallowed references and multiple outputs derivations: NixOS/nix#2310

That only appears to happen with disallowedRequisites.
