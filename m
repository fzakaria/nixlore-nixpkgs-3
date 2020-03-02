From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: add pythonRemoveTestsDirHook
Date: Mon, 02 Mar 2020 17:40:17 +0000
Message-ID: <81538.c593524679@nixpkgs.nixlore.dev>
In-Reply-To: <81538@nixpkgs.nixlore.dev>
References: <81538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81538#issuecomment-593524679
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it to being a hook

Seeing as the "tests" package on pypi https://pypi.org/project/tests/ is defunct, I think it's safe that you will never want a top-level "tests" package
