From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] sage: 8.9 -> 9.0, switch to python3
Date: Tue, 20 Oct 2020 08:29:18 +0000
Message-ID: <70474.c712686048@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-712686048
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, thank you so much for your effort, @timokau!

While I am not a SageMath user as an author, I want to keep SageMath working, as some cryptographers use the software to describe and analyze algorithms. (According to a quick survey by Google `site:eprint.iacr.org <software>` queries, the popularity seems somewhere between Mathematica and Magma.)

I guess I cannot maintain the package alone since I am a novice Nix user and SageMath is so complex, but I am glad to become a co-maintainer with some help from experienced Nix developer(s).
