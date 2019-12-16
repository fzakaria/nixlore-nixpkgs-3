From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitiles: init
Date: Mon, 16 Dec 2019 05:14:33 +0000
Message-ID: <74862.c565908233@nixpkgs.nixlore.dev>
In-Reply-To: <74862@nixpkgs.nixlore.dev>
References: <74862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74862#issuecomment-565908233
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what you’re talking about is actually a change from `fetchgit` to `fetchFromGitHub` I did as cleanup while introducing `fetchFromGitiles` in the same file. I dropped the `refs/tags/` prefix for consistency with the rest of Nixpkgs, where `refs/tags/` is used rarely.
