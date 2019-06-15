From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot bind port in sandbox on macOS
Date: Sat, 15 Jun 2019 18:54:10 +0000
Message-ID: <63072.c502390893@nixpkgs.nixlore.dev>
In-Reply-To: <63072@nixpkgs.nixlore.dev>
References: <63072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63072#issuecomment-502390893
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you also need to set __darwinAllowLocalNetworking:

https://github.com/NixOS/nix/blob/5f6840fbb49ae5b534423bd8a4360646ee93dbaf/src/libstore/build.cc#L2961
