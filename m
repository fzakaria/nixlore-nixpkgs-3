From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsynth: 0.3.9 -> 0.4.4
Date: Fri, 08 Dec 2017 20:16:04 +0000
Message-ID: <32468.c350361569@nixpkgs.nixlore.dev>
In-Reply-To: <32468@nixpkgs.nixlore.dev>
References: <32468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32468#issuecomment-350361569
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `libsForQt5` (see examples in `all-packages.nix`) and put `cmake`, `pkgconfig` in `nativeBuildInputs`.
