From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use buildRustCrate?
Date: Sun, 17 Dec 2017 13:41:33 +0000
Message-ID: <32720.c352256538@nixpkgs.nixlore.dev>
In-Reply-To: <32720@nixpkgs.nixlore.dev>
References: <32720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32720#issuecomment-352256538
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ne-sted yeah... now try to `nix-build <your file> -A imag_0_5_0` and wait for the out-of-memory error I posted above.
