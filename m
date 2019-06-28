From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging the Deepin Desktop Environment
Date: Fri, 28 Jun 2019 14:27:17 +0000
Message-ID: <59023.c506754038@nixpkgs.nixlore.dev>
In-Reply-To: <59023@nixpkgs.nixlore.dev>
References: <59023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59023#issuecomment-506754038
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @romildo I think this could be a very informative read for us [linuxdeepin/developer-center#1093](https://github.com/linuxdeepin/developer-center/issues/1093) (particularly on there frequent releases)
> 
> They seem to move at a very fast rate and I'm wondering how we can align this in our release process to get the best experience for the end user.

Summarizing: they release new versions of packages very fast, without any indication of stability. Sometimes the released code is unstable. That is making packagers (mainly of archlinux derivative distributions) unhappy.

If there was a way of telling which releases are stable, it would be simpler. For now we can complete the packaging of DDE so that we can use it ourselves for testing, and fixing packaging issues. We can try to update frequently and test the desktop environment to check that it mostly works.
