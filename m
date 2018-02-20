From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: get rid of composableDerivation
Date: Tue, 20 Feb 2018 21:21:55 +0000
Message-ID: <35243.c367123842@nixpkgs.nixlore.dev>
In-Reply-To: <35243@nixpkgs.nixlore.dev>
References: <35243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35243#issuecomment-367123842
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the only difference between `default.nix` and `2_3.nix` is the version and the hash so we could just use an override.

Also, we should update to the latest patch release.
