From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maa-assistant-arknights: 5.24.2 -> 6.22.0
Date: Mon, 14 Dec 2026 14:11:48 +0000
Message-ID: <575756.r6332207360@nixpkgs.nixlore.dev>
In-Reply-To: <575756@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756#pullrequestreview-6332207360
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Probably needs a `__darwinAllowLocalNetworking = true;` to fix the tests. https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/46094941488/job/140824093424#step:6:16301
