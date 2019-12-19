From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitPrivate: Remove fetcher
Date: Thu, 19 Dec 2019 04:52:26 +0000
Message-ID: <73406.c567331986@nixpkgs.nixlore.dev>
In-Reply-To: <73406@nixpkgs.nixlore.dev>
References: <73406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73406#issuecomment-567331986
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this be a good reason to restore `fetchgitPrivate`?

Alternatively is there a way for `builtins.fetchGit` have a wrapper that could be a drop-in replacement for `fetchgit`? Or (maybe even better) `fetchgit` use `builtins.fetchGit`? In last case that would make `fetchgit` and `fetchFromGithub` automatically work with private repos.
