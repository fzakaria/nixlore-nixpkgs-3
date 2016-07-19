From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.20: update all to latest
Date: Tue, 19 Jul 2016 12:18:36 +0000
Message-ID: <17101.c233614654@nixpkgs.nixlore.dev>
In-Reply-To: <17101@nixpkgs.nixlore.dev>
References: <17101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17101#issuecomment-233614654
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing there was only one minor version bump and a lot of churn. I guess the last changes to src.nix files have been done by hand, although there is a maintainer script that generates those files (it creates minor differences).

My motivation for this PR was mostly getting the two 3.18 packages up to 3.20 (which the above PRs did). So closing this one.
