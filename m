From: "lavoiesl" <lavoiesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snappy does not provide a pkg-config
Date: Mon, 28 Oct 2019 16:41:14 +0000
Message-ID: <72179.c547036032@nixpkgs.nixlore.dev>
In-Reply-To: <72179@nixpkgs.nixlore.dev>
References: <72179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72179#issuecomment-547036032
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened a PR on the snappy codebase: https://github.com/google/snappy/pull/86

It is waiting for review and then nixpkgs will need to be updated.

Note how the PR has to handle the absolute path being configured in cmake by nix
