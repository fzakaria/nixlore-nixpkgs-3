From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {php,wordpress}: fix cross compile
Date: Mon, 21 Dec 2026 17:29:16 +0000
Message-ID: <567068.r6445297487@nixpkgs.nixlore.dev>
In-Reply-To: <567068@nixpkgs.nixlore.dev>
References: <567068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567068#pullrequestreview-6445297487
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.
While I'd prefer to have some investigation whether we can get rid of the ac_cv_prog_* stuff by doing autoconf ourselves, I realized that this isn't as trivial as I hoped. This PR has waited long enough and fixes a real problem, hence merging.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
