From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs-ng: unbreak - Backport from master
Date: Sun, 21 Apr 2019 10:22:46 +0000
Message-ID: <59567.c485240903@nixpkgs.nixlore.dev>
In-Reply-To: <59567@nixpkgs.nixlore.dev>
References: <59567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59567#issuecomment-485240903
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dank je @FPtje! 

Please use the `-x` flag when cherry-picking next time. This ensures that a line is appended that says "(cherry picked from commit ...)" to the original commit message in order to indicate which commit this change was cherry-picked from. I've now forced pushed a commit which has this line.

I'll merge when the checks are green.
