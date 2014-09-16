From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-* and fetch* improvements
Date: Tue, 16 Sep 2014 17:58:59 +0000
Message-ID: <4107.c55785342@nixpkgs.nixlore.dev>
In-Reply-To: <4107@nixpkgs.nixlore.dev>
References: <4107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4107#issuecomment-55785342
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan: correct.

Ideally we would detect a problem with ssl and echo user friendly warning how to handle such situation in different use cases (someone is faking the cert, you hit a self-signed cert, etc). But that's a nice-to-have.
