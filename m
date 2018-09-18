From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dde-api: init at 3.1.30 [WIP]
Date: Tue, 18 Sep 2018 13:45:11 +0000
Message-ID: <46833.c422399110@nixpkgs.nixlore.dev>
In-Reply-To: <46833@nixpkgs.nixlore.dev>
References: <46833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46833#issuecomment-422399110
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix expression `default1.nix` is an attempt to do a standard package, instead of a go package.

But with this approach I am stuck at how to get the go library dependencies like `gopkg.in/alecthomas/kingpin.v2`, `github.com/nfnt/resize`, and `github.com/cryptix/wav golang.org/x/net/context`.
