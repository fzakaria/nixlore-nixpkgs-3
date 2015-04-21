From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added hwinfo
Date: Tue, 21 Apr 2015 10:05:14 +0000
Message-ID: <7479.c94727955@nixpkgs.nixlore.dev>
In-Reply-To: <7479@nixpkgs.nixlore.dev>
References: <7479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7479#issuecomment-94727955
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the current version fetches the .tar.gz files from github. I did need to create a VERSION file and needed to skip generating the changelog (which did not seem to be used by the compiling process nor executable itself).

Thanks @codyopel for the suggestion. It's much cleaner now
