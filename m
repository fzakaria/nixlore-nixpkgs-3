From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk: 11.0.1 -> 11.0.2 (x86_64-linux only)
Date: Wed, 30 Jan 2019 13:03:00 +0000
Message-ID: <54496.c458935702@nixpkgs.nixlore.dev>
In-Reply-To: <54496@nixpkgs.nixlore.dev>
References: <54496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54496#issuecomment-458935702
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that `platforms` doesn't contain `i686-linux` if it is not available in `sources.json`, so `nix-build` will refuse to start to build it. But the log shows that it tried to build the package, then failed to build it.
