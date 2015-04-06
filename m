From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] KDE5 fixes in staging branch
Date: Mon, 06 Apr 2015 19:29:40 +0000
Message-ID: <7178.c90206631@nixpkgs.nixlore.dev>
In-Reply-To: <7178@nixpkgs.nixlore.dev>
References: <7178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7178#issuecomment-90206631
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial fix for startkde was incomplete, since there were other places qt5 tools were used. I've changed the PR to include the proper fix, by relying on qt5.tools.
