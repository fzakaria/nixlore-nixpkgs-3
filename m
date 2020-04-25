From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: be more specific in the nscd.enable description on what breaks
Date: Sat, 25 Apr 2020 16:26:35 +0000
Message-ID: <86010.c619404920@nixpkgs.nixlore.dev>
In-Reply-To: <86010@nixpkgs.nixlore.dev>
References: <86010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86010#issuecomment-619404920
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new description is definitely better, but I'd guess it still doesn't mean much to most people. Tbh, before I was forced to look into it, I barely knew anything about the whole mechanism (not that I really understand a lot about it now…).

So maybe we should give a "real world" example. Something along the lines of "For example, this means you will not be able to see which dynamic user owns a file or directory."
