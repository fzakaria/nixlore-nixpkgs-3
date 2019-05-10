From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fetch patches from the bug tracker.
Date: Fri, 10 May 2019 19:43:50 +0000
Message-ID: <61247.c491408384@nixpkgs.nixlore.dev>
In-Reply-To: <61247@nixpkgs.nixlore.dev>
References: <61247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61247#issuecomment-491408384
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's right, in the future please try to use `fetchpatch` whenever possible. It is too late to switch now, because, as I said, those patches are already in nixpkgs git repo. Also it's not a big deal since they are tiny files anyway. Thank you for the effort, though!
