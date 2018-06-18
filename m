From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell generic-builder: Always use separate pkg db for custom setup
Date: Mon, 18 Jun 2018 18:46:09 +0000
Message-ID: <41939.c398156018@nixpkgs.nixlore.dev>
In-Reply-To: <41939@nixpkgs.nixlore.dev>
References: <41939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41939#issuecomment-398156018
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Oh, I saw something similar. Cabal clearly has missing setup depends, and some other packages might as well. See e.g. https://github.com/NixOS/nixpkgs/pull/39735/files#diff-8f392bd0e4fd42a66d9e0cd4901ec287R1055.
