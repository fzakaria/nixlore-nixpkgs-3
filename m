From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: 3.7.0 -> 3.8.0
Date: Mon, 21 Dec 2026 04:34:47 +0000
Message-ID: <605196.c7901687339@nixpkgs.nixlore.dev>
In-Reply-To: <605196@nixpkgs.nixlore.dev>
References: <605196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605196#issuecomment-7901687339
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221043447.movS04Vv0XURed1w_jEIh9PHOgkna9b8PgHPYVS1su8@z>

Think I figured it out, there's a bug with bun's isolated linker that causes the output to be missing a symlink sometimes https://github.com/oven-sh/bun/issues/30209.

Gonna close this and open a new PR for this bump (and try and make the typescript-deps more reducible).
