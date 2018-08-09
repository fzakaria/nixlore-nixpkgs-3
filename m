From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Thu, 09 Aug 2018 14:46:44 +0000
Message-ID: <40826.c411783644@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-411783644
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, current `staging` is rather broken (>52k build fails on Hydra) so it's difficult to try and build anything rebased on that - it results in a local rebuild of pretty much everything starting with `gcc`.

So I propose to merge this as is and fix `biber` later when staging has been sufficiently rebuilt.
