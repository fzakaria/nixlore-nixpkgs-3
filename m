From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: fix compatibility with Xcode 11
Date: Thu, 26 Sep 2019 18:16:25 +0000
Message-ID: <68534.c535625258@nixpkgs.nixlore.dev>
In-Reply-To: <68534@nixpkgs.nixlore.dev>
References: <68534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68534#issuecomment-535625258
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW build failure by ofBorg is expected, the macvim package breaks purity and won't build under sandboxing.
