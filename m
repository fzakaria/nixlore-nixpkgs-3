From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: hash changed
Date: Thu, 06 Dec 2018 20:43:56 +0000
Message-ID: <51635.c445022985@nixpkgs.nixlore.dev>
In-Reply-To: <51635@nixpkgs.nixlore.dev>
References: <51635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51635#issuecomment-445022985
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greydot unfortunately, sometimes software projects update different package sources with different sha256sums on their website, which will then error during build, until it gets fixed again

Can you add a Pull Request, updating the hash in pkgs/applications/networking/browsers/vivaldi/default.nix?
