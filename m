From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Only build libseccomp on supported systems
Date: Mon, 26 Feb 2018 16:54:38 +0000
Message-ID: <35522.c368569841@nixpkgs.nixlore.dev>
In-Reply-To: <35522@nixpkgs.nixlore.dev>
References: <35522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35522#issuecomment-368569841
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: Long term, I hope we can avoid these one-off, yet globally exposed, predicates. But they're fine for now, especially because they're easily triaged since they are all in `inspect.nix`.
