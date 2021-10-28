From: "arthuraa" <arthuraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compass can't find adaptor for it's own mixins
Date: Thu, 28 Oct 2021 20:29:39 +0000
Message-ID: <15676.c954179228@nixpkgs.nixlore.dev>
In-Reply-To: <15676@nixpkgs.nixlore.dev>
References: <15676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15676#issuecomment-954179228
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I take back what I said earlier: if I just regenerate `Gemfile.lock` and `gemset.nix` in nixpkgs and install the package using `nix-env`, `compass` seems to work fine.
