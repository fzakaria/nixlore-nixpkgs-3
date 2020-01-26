From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Sun, 26 Jan 2020 02:50:00 +0000
Message-ID: <78495.c578463569@nixpkgs.nixlore.dev>
In-Reply-To: <78495@nixpkgs.nixlore.dev>
References: <78495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78495#issuecomment-578463569
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works fine for the new behavior, but needs a bit more work for backwards compat on legacy behavior; will re-open when ready.
