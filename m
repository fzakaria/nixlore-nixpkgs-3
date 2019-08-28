From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use mailcap mime.types
Date: Wed, 28 Aug 2019 09:13:26 +0000
Message-ID: <67566.c525656793@nixpkgs.nixlore.dev>
In-Reply-To: <67566@nixpkgs.nixlore.dev>
References: <67566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67566#issuecomment-525656793
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> most other distributions don't ship the nginx mime.types

Another option would be to simply copy that file into nginx when building nginx.
