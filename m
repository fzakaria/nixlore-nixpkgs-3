From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rst2ansi: 0.1.5-unstable-2025-02-12 -> 0.1.5
Date: Sun, 27 Dec 2026 09:34:55 +0000
Message-ID: <496321.c8117056922@nixpkgs.nixlore.dev>
In-Reply-To: <496321@nixpkgs.nixlore.dev>
References: <496321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496321#issuecomment-8117056922
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is correct. The upstream commit we use is not the one tagged with 0.1.5, so the version string should reflect that. It's true that the date in our version string doesn't match the upstream commit precisely, but I don't think it matters that much and this PR is not fixing it anyway. Closing
