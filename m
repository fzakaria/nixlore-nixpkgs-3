From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 08:22:17 +0000
Message-ID: <58997.c480190762@nixpkgs.nixlore.dev>
In-Reply-To: <58997@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#issuecomment-480190762
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This security update was under the radar, because the CVE wasn't formatted correctly. 0.19.8.1 is still affected (and the package hasn't seen a release since ages) but the CVE only talks about 0.19.8.

I'd also like to get a backport to 18.09 if possible, thanks!
