From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aggregateModules: use stdenvNoCC instead of stdenv
Date: Tue, 27 Aug 2019 18:52:02 +0000
Message-ID: <67579.r280402638@nixpkgs.nixlore.dev>
In-Reply-To: <67579@nixpkgs.nixlore.dev>
References: <67579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67579#pullrequestreview-280402638
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

That line (introduced in [1]) is probably not needed or can be replaced with something like "shopt -s nullglob" or some other bit from setup.sh of that time[2].

[1] https://github.com/NixOS/nixpkgs/commit/089eef511c7e865867d6abf7a22bc2df8cacbf99
[2] https://github.com/NixOS/nixpkgs/blob/089eef511c7e865867d6abf7a22bc2df8cacbf99/pkgs/stdenv/generic/setup.sh

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
