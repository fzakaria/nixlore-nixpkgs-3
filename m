From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] rstudio is broken
Date: Wed, 29 Sep 2021 20:03:11 +0000
Message-ID: <85921.c930501100@nixpkgs.nixlore.dev>
In-Reply-To: <85921@nixpkgs.nixlore.dev>
References: <85921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85921#issuecomment-930501100
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheSirC please test it by running `nix run nixpkgs#nixpkgs-review pr 139887` in a cloned nixpkgs. after it is done building run the binary in `./result`
