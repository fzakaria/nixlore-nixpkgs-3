From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix dead homepages
Date: Tue, 29 Dec 2026 13:06:38 +0000
Message-ID: <608802.c8186470272@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802#issuecomment-8186470272
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229130638.4iLVkWftaGbGrQWt3ZOuqM7EvJyo7DP4MME-3eDDotQ@z>

@thunze The gtkmm domain was hijacked after upstream stopped renewing it. I confirmed this with upstream a while back, see https://github.com/NixOS/nixpkgs/pull/582372

I missed glibmm back then.
