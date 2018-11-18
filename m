From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cleanup of dead packages after Gna.org closure
Date: Sun, 18 Nov 2018 18:43:22 +0000
Message-ID: <50614.c439715447@nixpkgs.nixlore.dev>
In-Reply-To: <50614@nixpkgs.nixlore.dev>
References: <50614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50614#issuecomment-439715447
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I missed that `poker-eval` was referenced in Haskell packages...

@ryantm @basvandijk @peti can one of you remove `haskellPackages.poker-eval` properly? I have no clue about Haskell packaging, I just know that `hackage-packages.nix` is auto-generated and that I should not mess with it manually :cat2:
