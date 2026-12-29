From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix dead homepages
Date: Tue, 29 Dec 2026 10:43:29 +0000
Message-ID: <608802.r6543609385@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802#pullrequestreview-6543609385
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229104329.XTpR8YbtCsq0fgtX3TU0QVpF1oLwc_Kz_LDUguDgitE@z>

- Can we not put changes to completely unrelated packages in the same commit? ("glibmm, gyp, omegat, selinux-refpolicy")
- Reviewing the glibmm changes: https://gtkmm.org/ is technically not a dead link (anymore?), so the commit message shouldn't say it is imo. Although some subpages seem to have been replaced by some "pay to see an archived version of the old site" crap, so I definitely wouldn't oppose switching the link over to GitLab
