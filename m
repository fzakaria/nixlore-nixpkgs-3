From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Consolidate tests into one meta job
Date: Tue, 25 Apr 2017 09:51:52 +0000
Message-ID: <25196.c296979601@nixpkgs.nixlore.dev>
In-Reply-To: <25196@nixpkgs.nixlore.dev>
References: <25196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25196#issuecomment-296979601
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure you rename it in make-tarball.nix too:

https://github.com/NixOS/nixpkgs/blob/7a586794d4378d7a6432192700a4706083d58388/pkgs/top-level/make-tarball.nix#L60
