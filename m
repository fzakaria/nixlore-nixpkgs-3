From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: package "mfirstuc"
Date: Sat, 27 Aug 2016 13:32:53 +0000
Message-ID: <15829.c242917418@nixpkgs.nixlore.dev>
In-Reply-To: <15829@nixpkgs.nixlore.dev>
References: <15829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15829#issuecomment-242917418
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

> Ah, right, I forgot some of the packages were updated unnaturally in 7abe192 so the set is rather inconsistent ATM and the glossaries version is probably without mfirstuc now.

This is exactly the case and prevents one from using `glossaries` on the unstable channel. How fast can we get the current version in master to propagate to unstable? Do we need an intermediate solution?
