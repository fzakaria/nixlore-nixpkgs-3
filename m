From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] libnotify: 0.8.8 -> 0.8.9
Date: Fri, 18 Dec 2026 22:55:35 +0000
Message-ID: <604430.r6419362497@nixpkgs.nixlore.dev>
In-Reply-To: <604430@nixpkgs.nixlore.dev>
References: <604430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604430#pullrequestreview-6419362497
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between `master` and `staging` (88f20e74cf7ce13451f414bbda995a3a220435e0 at the time of writing):
  - Verified that `libnotify` builds on all 3 major platforms
  - Verified that `gnome-settings-daemon` and `nautilus` (reverse dependencies of libnotify) build on `x86_64-linux`
  - Verified basic functionality of the `notify-send` binary on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
