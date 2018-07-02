From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Mon, 02 Jul 2018 03:19:23 +0000
Message-ID: <40689.c401660744@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-401660744
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the gcc flags see #42832 for an example of configuring a bazel toolchain. That makes the whole nix hacks and wrappers redundant at least as far as bazel goes.
