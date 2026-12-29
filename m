From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-forked: fix with pytest 9.2
Date: Tue, 29 Dec 2026 10:35:27 +0000
Message-ID: <608455.c8182623357@nixpkgs.nixlore.dev>
In-Reply-To: <608455@nixpkgs.nixlore.dev>
References: <608455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608455#issuecomment-8182623357
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda The first commit adds the patch that fixes the pytest 9.2 break. The second commit enables the package tests, which the patch makes possible. These are two different changes, so I kept them as separate commits. If you prefer one commit, I can squash them.

The patch is now vendored as `fix-pytest-9.2.patch` (983154c).
