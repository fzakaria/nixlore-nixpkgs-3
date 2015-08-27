From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack2: update from b5bceb to 460063
Date: Thu, 27 Aug 2015 08:11:20 +0000
Message-ID: <9467.c135335582@nixpkgs.nixlore.dev>
In-Reply-To: <9467@nixpkgs.nixlore.dev>
References: <9467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9467#issuecomment-135335582
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah, so if we added an expression for jack2-git, that would be OK for your development work (or if you override it locally)

It's not so bad working from my nixpkgs fork for now. But I'm also collaborating with people from other distros whose package managers have updated to include this fix. For example, debian: https://packages.debian.org/source/sid/jackd2
