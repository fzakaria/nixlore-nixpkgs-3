From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: fix darwin build
Date: Sat, 17 Mar 2018 16:50:31 +0000
Message-ID: <37246.c373934957@nixpkgs.nixlore.dev>
In-Reply-To: <37246@nixpkgs.nixlore.dev>
References: <37246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37246#issuecomment-373934957
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome!

One thing I've started doing on projects that don't work with LLVM is setting ```stdenv = gccStenv;```. That could avoid having this extra patch. Not that there's anything wrong with extra patches but we need to start getting better at upstreaming them.
