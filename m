From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix paths returned by qmake -query
Date: Fri, 26 Jul 2019 13:23:27 +0000
Message-ID: <57097.c515449622@nixpkgs.nixlore.dev>
In-Reply-To: <57097@nixpkgs.nixlore.dev>
References: <57097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57097#issuecomment-515449622
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke qt-full-5*

Hydra evals:
 * [qt-full-5.11.3](https://hydra.nixos.org/build/96834752)
 * [qt-full-5.12.3](https://hydra.nixos.org/build/96812252)
 * [qt-full-5.9.7](https://hydra.nixos.org/build/96823328)
