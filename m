From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] json-glib: fix CVE-2026-120194
Date: Wed, 16 Dec 2026 16:15:50 +0000
Message-ID: <601360.r6375329123@nixpkgs.nixlore.dev>
In-Reply-To: <601360@nixpkgs.nixlore.dev>
References: <601360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601360#pullrequestreview-6375329123
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216161550._QuNq2dPifguBQ9j_Hte62wVOsT4apegi8y9zIEA2Uo@z>

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between `release-26.11` and `staging-26.11` (58783916956033374705897fdee2b5c3d3a6cb02 at the time of writing), built on platform:
  - `x86_64-linux` — `json-glib`, `json-glib.tests`, `ibus`
  - `aarch64-linux` — `json-glib`, `json-glib.tests`, `ibus`
  - `aarch64-darwin` — `json-glib`

Security tracker issue: https://github.com/NixOS/nixpkgs/issues/581718

Reviewed-by: thunze <thunze@users.noreply.github.com>
