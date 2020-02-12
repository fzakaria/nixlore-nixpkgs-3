From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra: nixos/release-20.03 and unstable fails to evaluate
Date: Wed, 12 Feb 2020 21:43:11 +0000
Message-ID: <79907.c585432498@nixpkgs.nixlore.dev>
In-Reply-To: <79907@nixpkgs.nixlore.dev>
References: <79907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79907#issuecomment-585432498
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did notice that the hydra jobsets for "trunk" now take over 100 seconds to evaluate, where they use to be significantly lower when I first started viewing hydra >6 months ago.
