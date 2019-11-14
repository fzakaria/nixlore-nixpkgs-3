From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_1: Properly name CVE patch
Date: Thu, 14 Nov 2019 16:39:00 +0000
Message-ID: <72076.c553971341@nixpkgs.nixlore.dev>
In-Reply-To: <72076@nixpkgs.nixlore.dev>
References: <72076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72076#issuecomment-553971341
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg It matters in that respect that people run vulnix on their own systems. There they do obviously not have the global Vulnerability Roundup whitelist. Naming patches correctly helps to get better results on clean runs.

So I encourage you to rebase this PR so that it can be cleanly merged.
