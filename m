From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library system-fileio tests fail
Date: Wed, 04 Feb 2015 18:05:09 +0000
Message-ID: <6144.c72905691@nixpkgs.nixlore.dev>
In-Reply-To: <6144@nixpkgs.nixlore.dev>
References: <6144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6144#issuecomment-72905691
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, it looks like the weird file name is causing trouble on your system, maybe because your file system or locale environment doesn't support it. I'm just guessing, though.
