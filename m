From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx: 1.8.3 -> 2.2.0
Date: Mon, 28 Oct 2019 14:06:23 +0000
Message-ID: <71601.c546962024@nixpkgs.nixlore.dev>
In-Reply-To: <71601@nixpkgs.nixlore.dev>
References: <71601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71601#issuecomment-546962024
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ahh, I forgot to include sphinx itself when I cherry-picked the range. Sorry for that.

Yep. But having sphinx in its own update isn't that bad, as it is the sphinx package itself which will trigger the mass rebuilds and probably break building of documentation for some packages.
