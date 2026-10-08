From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub2: 2.14 -> 2.16
Date: Thu, 08 Oct 2026 09:57:55 +0000
Message-ID: <567181.c6057364153@nixpkgs.nixlore.dev>
In-Reply-To: <567181@nixpkgs.nixlore.dev>
References: <567181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567181#issuecomment-6057364153
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008095755.9mi1yspQ8LH30ZAiBbgSh9qn6KSVzryKVd58dDdgFiE@z>

I'm in favor of merging this for 26.11. 2.14 has a regression that is failing builds on my side.

Fix that landed after 2.14 (and is in 2.16)
- https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/122
- https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/122/diffs?commit_id=62289192bb45bd90f5917c53fd29083d9a9672b1
