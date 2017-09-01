From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-stdenv: fix default stdlib
Date: Fri, 01 Sep 2017 21:42:16 +0000
Message-ID: <28870.r60248151@nixpkgs.nixlore.dev>
In-Reply-To: <28870@nixpkgs.nixlore.dev>
References: <28870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28870#pullrequestreview-60248151
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think https://github.com/NixOS/nixpkgs/pull/28870/files#diff-ae6d7fc8f1059168bd391972ef177c31R43 will unfortunately ensure that's defined no matter what. We'll have to special case that var taking it out of the loop.
