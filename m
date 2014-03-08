From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apt-offline: offline APT package manager
Date: Sat, 08 Mar 2014 19:41:42 +0000
Message-ID: <1837.c37107509@nixpkgs.nixlore.dev>
In-Reply-To: <1837@nixpkgs.nixlore.dev>
References: <1837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1837#issuecomment-37107509
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the best practice for setting meta.platforms?  In theory, it might work on all platforms, but I can only test it on Linux.  Should I set meta.platforms = all, then remove platforms if Hydra shows build failures?
