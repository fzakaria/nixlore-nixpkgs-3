From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerdp: 20160909 -> 20170201 and rename freerdpStable to freerdp_legacy
Date: Sun, 05 Feb 2017 03:11:57 +0000
Message-ID: <22432.c277494421@nixpkgs.nixlore.dev>
In-Reply-To: <22432@nixpkgs.nixlore.dev>
References: <22432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22432#issuecomment-277494421
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Name it `legacy` or `_1` or something, if `stable` is a problem. All of the issues in the cve list are denial of service, so it's not *that* awful and presumably it'll be removed in the medium-long term. In any event, by simply having both versions, this would've been integrated already :) (hence the proliferation of `_suffix` packages, it's just easier to get on with things that way).
