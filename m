From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium freezes at start
Date: Tue, 20 Jun 2017 21:38:17 +0000
Message-ID: <26730.c309899410@nixpkgs.nixlore.dev>
In-Reply-To: <26730@nixpkgs.nixlore.dev>
References: <26730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26730#issuecomment-309899410
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that commit "chromium: apply patch to fix chromecast" broke it because I have a working Chromium previously built based on cherry-picking from master, and its chromium expressions are the same 
 as currently is in release-17.03 except for the lack of that patch.
