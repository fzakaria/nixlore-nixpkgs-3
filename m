From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: add pythonRemoveTestsDirHook
Date: Mon, 02 Mar 2020 17:20:04 +0000
Message-ID: <81538.c593515112@nixpkgs.nixlore.dev>
In-Reply-To: <81538@nixpkgs.nixlore.dev>
References: <81538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81538#issuecomment-593515112
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I used to just build a sdist first, as I needed that anyway when distributing source code. IMO that's how we should do it when building from git.

I don't think we have a good mechanism to determine this, as both will hand us a `tar.gz`. I think going the hook route is fine if you want me to refactor to something similar to what @adisbladis posted
