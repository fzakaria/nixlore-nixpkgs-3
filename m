From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stable upstream branch?
Date: Fri, 14 Jul 2017 16:30:04 +0000
Message-ID: <27385.c315404523@nixpkgs.nixlore.dev>
In-Reply-To: <27385@nixpkgs.nixlore.dev>
References: <27385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27385#issuecomment-315404523
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your suggestion is likely to create some fewer conflicts, specifically on files where exactly the same changes have been picked from master to stable.  Those could be auto-solved by `git-rerere` in the approach I suggested, but it seems better to get rid of them.

I believe you can easily use the approach even without having an official branch like this.  Still, there could be one, as there won't be much work due to periodical re-merges due to multiple stable branches getting commits "in parallel" sometimes.
