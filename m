From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcint: init at 3.0.19
Date: Mon, 03 Feb 2020 20:12:28 +0000
Message-ID: <78871.r352528178@nixpkgs.nixlore.dev>
In-Reply-To: <78871@nixpkgs.nixlore.dev>
References: <78871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78871#pullrequestreview-352528178
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The commit name `libraries.libcint` suggests that `libcint` is part of the `libraries` package set (i.e. that you can `nix build libraries.libcint`. The commit should just be `libcint: init...`.

A rebase on latest master would be nice, since the maintainer commit is already merged.
