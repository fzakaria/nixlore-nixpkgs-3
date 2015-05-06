From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-7.10.1: fix user pkg db location for GHCJS
Date: Wed, 06 May 2015 20:07:56 +0000
Message-ID: <7719.c99589902@nixpkgs.nixlore.dev>
In-Reply-To: <7719@nixpkgs.nixlore.dev>
References: <7719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7719#issuecomment-99589902
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dnhgff That's a slightly different problem - the ghcjs binaries aren't being wrapped like the regular ghc ones. I've opened a PR here: https://github.com/NixOS/nixpkgs/pull/7734
