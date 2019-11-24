From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.7.1 -> 0.8.0
Date: Sun, 24 Nov 2019 11:43:27 +0000
Message-ID: <73962.c557880797@nixpkgs.nixlore.dev>
In-Reply-To: <73962@nixpkgs.nixlore.dev>
References: <73962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73962#issuecomment-557880797
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case we'd need to incorporate `Cargo.nix` into `nixpkgs`, otherwise we'd import-from-derivation is needed to build this package which is not enabled on Hydra.
