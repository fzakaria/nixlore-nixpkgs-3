From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Sat, 15 Mar 2014 01:09:19 +0000
Message-ID: <1187.c37711325@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-37711325
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit in this PR with the name "spl: Fix compilation with grsecurity's constify plugin and kernels < 3.8" has a conflict with another commit that was recently merged to master (zfs: Misc fixes).

The conflict is in the list of patches of the spl derivation, and the fix is to simply concatenate the list of patches in both sides of the conflict.

I have rebased the commits in this PR to fix the conflict.
