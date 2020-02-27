From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_14: init at 1.14 and switch to it
Date: Thu, 27 Feb 2020 13:30:38 +0000
Message-ID: <81071.c591971401@nixpkgs.nixlore.dev>
In-Reply-To: <81071@nixpkgs.nixlore.dev>
References: <81071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81071#issuecomment-591971401
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://golang.org/doc/devel/release.html#policy - only the last 2 releases are supported (i.e. go 1.12 is no longer supported). I think before go1.13 landed we only had 1 version of go. go 1.12 was kept around because a number of packages didn't work with go 1.13. I don't think there is a lot of benefit to keeping a go version around other than the latest one if we don't need it to build a given package.
