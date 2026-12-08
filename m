From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-switch-cli: 5.11.3 -> 5.13.0 and fix darwin tests
Date: Tue, 08 Dec 2026 07:52:22 +0000
Message-ID: <598884.c7510112482@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884#issuecomment-7510112482
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208075222.7MbyVMN2rjc0zZA5-Rj1nB5rKIOJc1d6THlox3zO5nI@z>

Ah it seems that you uncovered a flaky test! So lucky haha

**Update:** I decided to add a `--skip` instead of a `fetchpatch`, this way we don't have to deal with upstream updates until necessary. nixpkgs-review-gha in progress: https://github.com/bryango/nixpkgs-review-gha/actions/runs/48016450670
