From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim does not work on macOS 10.12 Sierra
Date: Fri, 09 Sep 2016 21:17:42 +0000
Message-ID: <18466.c246042543@nixpkgs.nixlore.dev>
In-Reply-To: <18466@nixpkgs.nixlore.dev>
References: <18466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18466#issuecomment-246042543
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I agree, I don't think we should be doing anything conditionally on host OS version. If we can't use jemalloc, let's just turn it off on darwin until we can. Or statically link the way homebrew does it, or whatever.
