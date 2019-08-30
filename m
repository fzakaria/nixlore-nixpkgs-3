From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: use wrapQtAppsHook for the client
Date: Fri, 30 Aug 2019 04:57:17 +0000
Message-ID: <66550.c526455507@nixpkgs.nixlore.dev>
In-Reply-To: <66550@nixpkgs.nixlore.dev>
References: <66550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66550#issuecomment-526455507
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though, I guess this becomes an issue with `quasselCore`. Well, it does work fine when wrapped, so maybe it's a non-issue?

Doesn't that mean `quasselCore` will end up pulling in extra runtime dependencies...?
