From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk 2.4: fixup build by using older icu again
Date: Mon, 23 Oct 2017 05:40:55 +0000
Message-ID: <30623.c338552969@nixpkgs.nixlore.dev>
In-Reply-To: <30623@nixpkgs.nixlore.dev>
References: <30623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30623#issuecomment-338552969
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this version for an internal doc browser like eclipse does should be OK but having (multiple) mail clients and browsers exposed to the internet using this version makes me quite uneasy.

I'll merge this to fix the build for now but what is the proper way to mark the externally facing applications that depend on this? Just ```broken = true;``` ?
