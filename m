From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd.service does not shut down cleanly
Date: Wed, 14 Dec 2016 00:40:55 +0000
Message-ID: <21136.c266907780@nixpkgs.nixlore.dev>
In-Reply-To: <21136@nixpkgs.nixlore.dev>
References: <21136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21136#issuecomment-266907780
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P.S. my `configuration.nix` is split into about 12 files to make it easier for me to find options, but much harder to attach it to a Github issue. At some point in the near future I'll merge as much of it as I can into one file and attach it, in case it helps diagnose this problem. It seems like the problem must be fairly system- or configuration-specific, since if this issue affected other people the extra 90 seconds added to the time it takes to shut down would surely be noticeable.
