From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: Enable perl modules needed for RSS image fetch
Date: Thu, 14 Mar 2019 17:41:42 +0000
Message-ID: <57629.c472982684@nixpkgs.nixlore.dev>
In-Reply-To: <57629@nixpkgs.nixlore.dev>
References: <57629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57629#issuecomment-472982684
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I honestly haven't checked 19.03 since I run 18.09 on my machine. The only potential change in backport I needed was to add explicit `stdenv.lib.` prefix to `makePerlPath`. What's the backport process in NixOS? Can I nominate a PR for backport? Can't find it described in docs. They only mention that I should `cherry-pick -xe`. Is it all there is? Are there criteria for acceptable backports?
