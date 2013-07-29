From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Mon, 29 Jul 2013 09:05:09 +0000
Message-ID: <784.c21707327@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21707327
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, if you wanted to install boost on a mac via brew you would do `brew install boost --with-c++11` anyway this was just a precautionary. As the mozart-oz platform uses c++11. So I wanted to try get information whether nixos has boost c++11 support.

So doing the "fixing the single program among dozens that doesn't know how to find them." The simplest way would just be to create tagged simlinks to the tagless boost libraries?
