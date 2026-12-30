From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.Rhdf5lib: avoid vendored libraries
Date: Wed, 30 Dec 2026 09:19:39 +0000
Message-ID: <609123.rc5096302954@nixpkgs.nixlore.dev>
In-Reply-To: <609123.patch.589624386131@nixpkgs.nixlore.dev>
References: <609123@nixpkgs.nixlore.dev> <609123.patch.589624386131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609123#discussion_r5096302954
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230091939.5ir7qKqj1kIxJLzoIlH1btaZMVUZPu57ZhXGefwgvSI@z>

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

is this still needed? since we're using the vendored hdf5?
