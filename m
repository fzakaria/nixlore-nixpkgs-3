From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.37.0 -> 1.38.0
Date: Thu, 26 Sep 2019 16:22:06 +0000
Message-ID: <69534.c535580381@nixpkgs.nixlore.dev>
In-Reply-To: <69534@nixpkgs.nixlore.dev>
References: <69534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69534#issuecomment-535580381
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `postPatch` phase needs an update on macOS: https://logs.nix.ci/?key=nixos/nixpkgs.69534&attempt_id=c1862a45-c16f-48d0-91e3-7b97d04d13b9

Since it does not look like we would get the test suite running again, how about removing all test-related patch commands in `postPatch`?
