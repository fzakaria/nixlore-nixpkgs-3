From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.14.1 -> 0.14.3
Date: Wed, 30 Dec 2026 14:24:56 +0000
Message-ID: <606374.c8223925074@nixpkgs.nixlore.dev>
In-Reply-To: <606374@nixpkgs.nixlore.dev>
References: <606374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606374#issuecomment-8223925074
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230142456.XuYvKRaCiTqVKdzPpqWM5TYU1HS9x2t9UZaoXev_HKE@z>

Checked the `aarch64-darwin` failure in the `nixpkgs-review-gha` run above: it is unrelated to this update (`open-webui-frontend` built fine; the failure is from pre-existing Darwin build failures on `master` in `microsoft-gsl` and `geos` / #607735).
