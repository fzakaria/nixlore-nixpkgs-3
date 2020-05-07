From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargoSha256 mismatch when it shouldn't - mismatches on it's own suggested sha
Date: Thu, 07 May 2020 12:51:17 +0000
Message-ID: <87081.c625235812@nixpkgs.nixlore.dev>
In-Reply-To: <87081@nixpkgs.nixlore.dev>
References: <87081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87081#issuecomment-625235812
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is working well. The `hors` tests don't seem to like the readonly file system used for build, and even in a normal dir the tests are pretty temperamental right now and fail like 50% of the time :sweat_smile: 

Shall I keep this open until the fix hits my machine on the unstable channels or close it now since there's been a fix merged?
