From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-managers/xterm: Disable by default
Date: Fri, 06 Sep 2019 08:47:43 +0000
Message-ID: <67355.c528769992@nixpkgs.nixlore.dev>
In-Reply-To: <67355@nixpkgs.nixlore.dev>
References: <67355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67355#issuecomment-528769992
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding a big fat "WARNING: If you had no explicit `desktopManager` previously, you will need to add one now!" is definitely a possibility, if not great UX. I'm not sure how to estimate how many relied on the previous behaviour, but I think it's reasonably common in the case where people are using `~/.xsession` to do the heavy-lifting -- the previous default just *worked* for that, even if it's sort of unintuitive once you start thinking about the fact that it was the xterm session taking over.
