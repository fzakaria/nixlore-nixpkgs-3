From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] gnome: 51.1 -> 51.2
Date: Thu, 10 Dec 2026 22:42:51 +0000
Message-ID: <600515.c7602950109@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515#issuecomment-7602950109
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210224251.i7yCSfpKCrELL4H231p7dGjbkj83rVeTnYE8YDuYoOo@z>

> The PR's base branch is set to `master`, and this PR causes 504 rebuilds. Please consider whether this PR causes a mass rebuild according to [our conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions).

We're just barely above 500 rebuilds here and AFAICT there is no single update causing this, so I'd say this is fine to go to `master`.
