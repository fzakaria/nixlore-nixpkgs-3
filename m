From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 07:00:20 +0000
Message-ID: <9682.c332105149@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332105149
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My biggest issue with renaming packages is that the normal-named package is usually *older*.

For example, `haskellPackages.sdl2-ttf` is version `1.0.0`, but `haskellPackages.sdl2-ttf_2_0_1` is version `2.0.1`. Version `1.0.0` has *literally none* of the high-level API `sdl2-ttf` is designed to provide, and is therefore practically useless, **but it is the default version**.

Rather than spending hours learning that, I could have just started using the latest version of the library, *like I thought I was*. Derivations that wanted `1.0.0` could have said so.
