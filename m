From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Sun, 16 Sep 2018 10:46:23 +0000
Message-ID: <46724.c421743603@nixpkgs.nixlore.dev>
In-Reply-To: <46724@nixpkgs.nixlore.dev>
References: <46724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46724#issuecomment-421743603
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you planning to switch it over to the source build you found?

That PKGBUILD is using the xbuild tool which has been deprecated in mono50 in favor of msbuild which currently isn't in nixpkgs. (see #29817)
I've seen a more maintained PKGBUILD that was using msbuild also.

So my hunch is even if I were to try xbuild it might not work.
(I've seen other packages failing to build here because of this).
