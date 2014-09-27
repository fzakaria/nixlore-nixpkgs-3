From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package update: go-1.3.1 -> go-1.3.2
Date: Sat, 27 Sep 2014 16:15:56 +0000
Message-ID: <4279.c57057476@nixpkgs.nixlore.dev>
In-Reply-To: <4279@nixpkgs.nixlore.dev>
References: <4279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4279#issuecomment-57057476
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, all the packages that depend on go1.3 [are already broken](https://github.com/NixOS/nixpkgs/issues/4291). I couldn't build go, or any package that depends on it because of the issue I referenced. Upgrading to this version using this pull request fixed that.
