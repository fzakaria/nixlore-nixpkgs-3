From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Thu, 16 Aug 2018 15:26:19 +0000
Message-ID: <44288.c413585144@nixpkgs.nixlore.dev>
In-Reply-To: <44288@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#issuecomment-413585144
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are you packaging 0.3.10-rc11 instead of 0.3.9?

That's a good question. The honest answer is, I didn't pay attention. However, giving it a bit more thorough look, it seems that 0.3.9 is 2 years old. Across Debian, rpmfind, Gentoo and Archlinux, the only equivalent package appears to be globalplatformpro-git from AUR, that is 0.3.10-rc8.[somegitrev].

I don't have strong opinions on rolling back to 0.3.9, though :) it looks like it's a package a bit like tinc: the pre-release is stable, and the officially-stable version is ancient -- but I don't have many data points to prove this.

> [review comments]

I've replied to some of them, should have fixed everything in my last commit! Also just noticed I used 4-spaces indentation on this file, for my defense it wasn't my usual computer.

I've pushed two commits for ease of review, should all be squashed before merge :)
