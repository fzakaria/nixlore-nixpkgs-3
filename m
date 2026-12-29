From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaywardlock: init at 26.12.1
Date: Tue, 29 Dec 2026 19:04:27 +0000
Message-ID: <608923.c8196624715@nixpkgs.nixlore.dev>
In-Reply-To: <608923@nixpkgs.nixlore.dev>
References: <608923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608923#issuecomment-8196624715
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229190427.IyGMUljqXqjB6YNk7OqAmtlgXvZxebFIwH0wBmreH1s@z>

Updated to stable 26.12.0 and addressed review comments:
- Enabled `doCheck` (159 passed, no skips needed).
- Set `meta.changelog` using `${finalAttrs.src.tag}` (without duplicating the `swaywardlock-` prefix since `src.tag` already includes it).
- Grouped function inputs by role.
