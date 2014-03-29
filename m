From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: konqueror could not use webkit engine
Date: Sat, 29 Mar 2014 15:07:57 +0000
Message-ID: <1670.c38998162@nixpkgs.nixlore.dev>
In-Reply-To: <1670@nixpkgs.nixlore.dev>
References: <1670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1670#issuecomment-38998162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapper is not needed to use WebKit as browser engine for konqueror,
you just install `kwebkitpart` into where `KDEDIRS` contains,
and then do `kbuildsycoca4` or restart kde.
