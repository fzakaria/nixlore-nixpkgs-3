From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: fix more warning related to loaOf deprecation
Date: Sat, 11 Jan 2020 10:24:35 +0000
Message-ID: <77501.c573303834@nixpkgs.nixlore.dev>
In-Reply-To: <77501@nixpkgs.nixlore.dev>
References: <77501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77501#issuecomment-573303834
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it is worth adding them to the list.

Why not? It won't hurt.

> home-manager also suffers from this

rycee mentioned they were using `loaOf` but never reply when I asked if home-manager could define and use its own `loaOf` type. If it's not possible (I don't know much about home-manager) we could still make a exception for home-manager.
