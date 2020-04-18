From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Build with VA-API but disable it by default
Date: Sat, 18 Apr 2020 12:20:24 +0000
Message-ID: <85253.c615857460@nixpkgs.nixlore.dev>
In-Reply-To: <85253@nixpkgs.nixlore.dev>
References: <85253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85253#issuecomment-615857460
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My testing on `x86_64` didn't show any important regressions, let's hope this'll work well with any GPU+driver combination (at least for the default case with `enableVaapi = false`). Also this PR should at least avoid the regressions from the last PR since we disable VA-API at runtime by default for now.

I'll merge it now :tada:

Note: The last force-push was just to clean up the history (rebase+squashing - no other changes).
