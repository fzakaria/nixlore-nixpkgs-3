From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaywardgreet: init at 26.12.1
Date: Tue, 29 Dec 2026 19:04:28 +0000
Message-ID: <608922.c8196625231@nixpkgs.nixlore.dev>
In-Reply-To: <608922@nixpkgs.nixlore.dev>
References: <608922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608922#issuecomment-8196625231
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229190428.hGvayXi6u3jUkW-J5mS9luFsl96CtcvRQdjxk7tSfnQ@z>

Updated to stable 26.12.0 and addressed review comments:
- Enabled `doCheck` (137 passed, no skips needed).
- Set `meta.changelog` using `${finalAttrs.src.tag}` (without duplicating the `swaywardgreet-` prefix since `src.tag` already includes it).
- Grouped function inputs by role.
