From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Mon, 30 Jul 2018 19:36:57 +0000
Message-ID: <42940.c408984181@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-408984181
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried some local builds after bumping xapian to 1.4.7:

- recoll, mu, kdeApplications.kalarm succeed
- notmuch still fails, same error as above (3 tests fail in T150-tagging).

The patch mentioned above has now been committed to xapian master, I'll add it here later today.
