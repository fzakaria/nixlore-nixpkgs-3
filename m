From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Tue, 16 Feb 2021 04:37:08 +0000
Message-ID: <85542.c779575365@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-779575365
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would anyone object if I rebased and separately submitted the mrustc init commit? It seems like there are still some open questions here about the bootstrapping, but maybe we can save the mrustc nix expression from bitrot and work on darwin support in the meantime.
