From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speex: fix CVE-2026-116741
Date: Wed, 16 Dec 2026 22:52:41 +0000
Message-ID: <603434.c7788407322@nixpkgs.nixlore.dev>
In-Reply-To: <603434@nixpkgs.nixlore.dev>
References: <603434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603434#issuecomment-7788407322
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think i am in the position to judge the overall PR, but is there a reason to vendor the patch and not fetch it (from a quick glance it looks merged upstream)?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
