From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build with clang 4.0?
Date: Mon, 20 Mar 2017 09:34:39 +0000
Message-ID: <24115.c287711240@nixpkgs.nixlore.dev>
In-Reply-To: <24115@nixpkgs.nixlore.dev>
References: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-287711240
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dezgeg. I think that I also need to somehow specify a suitable version of `nixpkgs` to use to avoid a dependency on the user's own setup of `nix`? (Thinking that in practice today most of the machines I am working on will not have `llvmPackages_4` available in their default `nixpkgs`.)
