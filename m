From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Some work on getting the ARM bootstrap tools working.
Date: Tue, 03 Feb 2015 18:00:38 +0000
Message-ID: <6042.c72701028@nixpkgs.nixlore.dev>
In-Reply-To: <6042@nixpkgs.nixlore.dev>
References: <6042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6042#issuecomment-72701028
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing, as far as I can tell, the `unpack` code in the native `make-bootstrap-tools.nix` (both current and the older version you're working with) is dead code only used for the test. The real unpack code is in `default.nix`. If we want the test it should be updated to use the non-dead code.
