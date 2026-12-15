From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Tue, 15 Dec 2026 20:36:19 +0000
Message-ID: <600199.r6359706844@nixpkgs.nixlore.dev>
In-Reply-To: <600199@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#pullrequestreview-6359706844
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `python3{13,14}Packages.dedalus` build on `x86_64-linux`
- Verified that an [example script](https://dedalus-project.readthedocs.io/en/latest/pages/examples/evp_1d_mathieu.html) for the library passes without errors for `python3{13,14}Packages.dedalus` on `x86_64-linux`

Welcome to nixpkgs! 🌟

Reviewed-by: thunze <thunze@users.noreply.github.com>
