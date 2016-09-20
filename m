From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: 4.02 -> 4.03.0
Date: Tue, 20 Sep 2016 09:53:17 +0000
Message-ID: <18776.c248256093@nixpkgs.nixlore.dev>
In-Reply-To: <18776@nixpkgs.nixlore.dev>
References: <18776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18776#issuecomment-248256093
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue you linked is irrelevant here. This isn't about Hydra at all. 

I don't think it's a separate issue, as we would have to invest more time in cleaning up if we decide that it's unnecessary to keep multiple past minor releases of `ocaml`.

Other than this, your `4.03.nix` looks like a copy of `4.02.nix`. I suggest refactoring so both use the same base as the same base and just override `version` and `src` for the respective release.
