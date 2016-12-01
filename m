From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Darwin closed-source apps: init Steam, Spotify
Date: Thu, 01 Dec 2016 18:00:13 +0000
Message-ID: <20670.c264245853@nixpkgs.nixlore.dev>
In-Reply-To: <20670@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670#issuecomment-264245853
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah I strongly disagree with that, for me there's no difference between an unfree derivation that targets linux or darwin. We also have other very large attribute sets that not everybody might care about (eg. the 10929 haskellPackages).

However I don't like adding packages that break at any point if a new version is released.
