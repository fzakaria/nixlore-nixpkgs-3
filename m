From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.koji: 1.13.0 -> 1.14.3, addressing CVE-2019-17109
Date: Mon, 04 Nov 2019 00:39:13 +0000
Message-ID: <72202.c549196702@nixpkgs.nixlore.dev>
In-Reply-To: <72202@nixpkgs.nixlore.dev>
References: <72202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72202#issuecomment-549196702
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, let's merge! :)

@risicle Could you open backport PRs to 19.03 and 19.09 with `git cherry-pick -x`, and ping me on them so I could merge? It's a 1.13 -> 1.14 version bump, which is pretty bad, but the CVE looks actually really serious, so unless you feel able to backport just the CVE fix I think it deserves the version bump -- especially as it looks like there is no user of the package in nixpkgs.
