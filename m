From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: wrong hash for cypari2 patch
Date: Thu, 14 Feb 2019 20:14:10 +0000
Message-ID: <55780.c463776616@nixpkgs.nixlore.dev>
In-Reply-To: <55780@nixpkgs.nixlore.dev>
References: <55780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55780#issuecomment-463776616
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is because I changed `fetchSageDiff` to use `cgit`s `rawdiff` instead of `patch`. No idea what I was thinking to do that without re-checking the hashes.
