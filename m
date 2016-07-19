From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: Correct dependencies
Date: Tue, 19 Jul 2016 09:38:40 +0000
Message-ID: <17076.c233581383@nixpkgs.nixlore.dev>
In-Reply-To: <17076@nixpkgs.nixlore.dev>
References: <17076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17076#issuecomment-233581383
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one of the two issues could be solved by changing the `hdf5` package to use `zlib` as a `propagatedBuildInput`. As I think this should be evaluated, I opened an issue: https://github.com/NixOS/nixpkgs/issues/17099
