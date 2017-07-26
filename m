From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbreak stdenv
Date: Wed, 26 Jul 2017 00:56:08 +0000
Message-ID: <27650.c317915313@nixpkgs.nixlore.dev>
In-Reply-To: <27650@nixpkgs.nixlore.dev>
References: <27650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27650#issuecomment-317915313
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `declare -g` is new syntax, so I'll have to use `eval` there instead.
