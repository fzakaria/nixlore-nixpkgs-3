From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-git miss libLLVM.so
Date: Sat, 26 Nov 2016 20:30:14 +0000
Message-ID: <19472.c263084010@nixpkgs.nixlore.dev>
In-Reply-To: <19472@nixpkgs.nixlore.dev>
References: <19472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19472#issuecomment-263084010
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few magic passes and an upgrade made `julia-git` work in master. Upgrading `julia` to `0.5.0` is non-trivial for some reason (I did expect a combination between `0.4.6` and fresh `master` expressions to work, but no…)
