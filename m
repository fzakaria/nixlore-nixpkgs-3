From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops broken in master
Date: Fri, 16 Nov 2018 02:08:12 +0000
Message-ID: <50419.c439257345@nixpkgs.nixlore.dev>
In-Reply-To: <50419@nixpkgs.nixlore.dev>
References: <50419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50419#issuecomment-439257345
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why it is actually using this file.
It dates back to very early versions of nixops: https://github.com/NixOS/nixops/commit/bac59ad1b04516510e9c67bbd82b3d310084b2ac#diff-6f15e27c3e048b98302b636c2b8f983bR7

I was able to replace with `with import <nixpkgs> {}` any problems for my setup.
