From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: init at 1.1.0
Date: Fri, 03 Jan 2020 13:36:57 +0000
Message-ID: <76646.c570573872@nixpkgs.nixlore.dev>
In-Reply-To: <76646@nixpkgs.nixlore.dev>
References: <76646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76646#issuecomment-570573872
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis: Oh. Sorry about that, I only noticed that it did break somewhere between `62ef77...ec29bb` and this commit at least has `pyopenssl` in the `overrides.nix`. Verified that this is unrelated.
(Edit: Turns out pyopenssl doesn't build locally for `62ef77` either, hydra did succeed for some reason though.)
