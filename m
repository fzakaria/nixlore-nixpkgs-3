From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim 7.4.23 crashes, runs fine in pure shell
Date: Tue, 26 Nov 2019 01:20:37 +0000
Message-ID: <73969.c558415222@nixpkgs.nixlore.dev>
In-Reply-To: <73969@nixpkgs.nixlore.dev>
References: <73969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73969#issuecomment-558415222
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks to me like it's faililng to load dutch locales, I'm assuming that a --pure nix-shell probably has default locales, so it works.
