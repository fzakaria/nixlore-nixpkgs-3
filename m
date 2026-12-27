From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-ai-harness: 2.54.0 -> 2.79.0
Date: Sun, 27 Dec 2026 22:55:16 +0000
Message-ID: <608246.c8132553482@nixpkgs.nixlore.dev>
In-Reply-To: <608246@nixpkgs.nixlore.dev>
References: <608246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608246#issuecomment-8132553482
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `oterm` failing on darwin, I suspect it is tied to the minor race condition fixed in the PR #608250.
The package works otherwise.
