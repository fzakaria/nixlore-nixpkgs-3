From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.django cleanup
Date: Wed, 07 Jun 2017 21:36:30 +0000
Message-ID: <26397.c306932479@nixpkgs.nixlore.dev>
In-Reply-To: <26397@nixpkgs.nixlore.dev>
References: <26397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26397#issuecomment-306932479
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh  https://github.com/lsix/nixpkgs/commit/f6624782b7654aad0a618324a14abe3565428166 properly marks the broken derivations. If you are ok with it, you could cherry-pick it.

With it, I can run `nox-review wip --against 14413421824a4176bc8a2b29063104796eb0a638` properly.
