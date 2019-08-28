From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use mailcap mime.types
Date: Wed, 28 Aug 2019 09:37:27 +0000
Message-ID: <67566.c525665491@nixpkgs.nixlore.dev>
In-Reply-To: <67566@nixpkgs.nixlore.dev>
References: <67566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67566#issuecomment-525665491
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > most other distributions don't ship the nginx mime.types
> 
> Another option would be to simply copy that file into nginx when building nginx.

Do you see any benefit in doing so? I think other distributions don't ship the nginx mime.types, because it would create a conflict, which is a problem we don't have .
