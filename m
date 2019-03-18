From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.arbtt: 0.10.1 -> 2019-01-27, dontCheck
Date: Mon, 18 Mar 2019 11:11:03 +0000
Message-ID: <57585.c473867615@nixpkgs.nixlore.dev>
In-Reply-To: <57585@nixpkgs.nixlore.dev>
References: <57585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57585#issuecomment-473867615
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I see it right, that [e98e4d2](https://github.com/NixOS/nixpkgs/commit/e98e4d21fa6744da13cd08fd4ebf585fdcdb19c2) cannot be backported to `release-19.03`?

We cannot port the whole commit, but it's possible to back-port the part of it that updates `arbtt`.
