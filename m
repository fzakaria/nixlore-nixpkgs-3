From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeorion: 0.4.8 -> 0.4.9
Date: Wed, 19 Feb 2020 20:24:00 +0000
Message-ID: <79805.c588431378@nixpkgs.nixlore.dev>
In-Reply-To: <79805@nixpkgs.nixlore.dev>
References: <79805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79805#issuecomment-588431378
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing on compile time error, missing Boost.Signal:

CMake Error at /nix/store/19nk1h014kjcvr99vz9lqx99cak8gpvz-cmake-3.16.3/share/cmake-3.16/Modules/FindPackageHandleStandardArgs.cmake:146 (message):
  Could NOT find Boost (missing: signals) (found suitable version "1.69.0",
