From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build tendermint in darwin
Date: Thu, 08 Aug 2019 03:27:59 +0000
Message-ID: <66307.c519348289@nixpkgs.nixlore.dev>
In-Reply-To: <66307@nixpkgs.nixlore.dev>
References: <66307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66307#issuecomment-519348289
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build it on Darwin. I think it's failing because you are using sandboxed builds on darwin.
I'm not sure if it's documented anywhere, but [sanboxing on darwin is not fully functional](https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478234495)
