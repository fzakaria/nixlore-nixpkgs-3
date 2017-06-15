From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ply: init at v1-beta1(9e810b1)
Date: Thu, 15 Jun 2017 16:56:13 +0000
Message-ID: <26583.c308802164@nixpkgs.nixlore.dev>
In-Reply-To: <26583@nixpkgs.nixlore.dev>
References: <26583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26583#issuecomment-308802164
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may want to use the `autoreconfHook` instead of `automake`, `autoconf` and the `preConfigure` hook.
