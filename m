From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speex: fix CVE-2026-116741
Date: Wed, 16 Dec 2026 23:07:26 +0000
Message-ID: <603434.c7788738601@nixpkgs.nixlore.dev>
In-Reply-To: <603434@nixpkgs.nixlore.dev>
References: <603434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603434#issuecomment-7788738601
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think i am in the position to judge the overall PR, but is there a reason to vendor the patch and not fetch it (from a quick glance it looks merged upstream)?
> 
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

There isn't a reason for it. I used the Debian patch because it was easier to write.
That being said, I agree that this should use the upstream patch directly. I'll do the update for this soon.
