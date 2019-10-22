From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: enable compiling with musl
Date: Tue, 22 Oct 2019 10:31:49 +0000
Message-ID: <71577.c544899687@nixpkgs.nixlore.dev>
In-Reply-To: <71577@nixpkgs.nixlore.dev>
References: <71577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71577#issuecomment-544899687
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before merging in, this PR should be changed so that `vte` takes `enableSystemd` as an argument as recommended by @nh2 in https://github.com/NixOS/nixpkgs/pull/71575#issuecomment-544782754.
