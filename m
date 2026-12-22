From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oxfmt: 0.82.0 -> 0.84.0; oxfmt-minimal: init at 0.84.0
Date: Tue, 22 Dec 2026 07:38:43 +0000
Message-ID: <605880.r6455140303@nixpkgs.nixlore.dev>
In-Reply-To: <605880@nixpkgs.nixlore.dev>
References: <605880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605880#pullrequestreview-6455140303
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222073843.CzHgqCdz4fsj7N4M2HXNwRbMnW-m5kPbD0gcEqtGCnI@z>

Approved.

`oxfmt --check` now picks up `.astro` and `.svelte` files by default, even with `astro` and `svelte` set to `false`

would be nice to add a small release note mentioning `ignorePatterns` to keep the previous behavior

---

 apart from that looks good to me

Reviewed-by: iamanaws <iamanaws@users.noreply.github.com>
