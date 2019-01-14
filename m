From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attr: fix issues with 2.4.48
Date: Mon, 14 Jan 2019 18:53:14 +0000
Message-ID: <53946.c454118326@nixpkgs.nixlore.dev>
In-Reply-To: <53946@nixpkgs.nixlore.dev>
References: <53946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53946#issuecomment-454118326
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duh, it's part of the stdenv, that explains why `stdenv.cc.libc.dev` didn't work (and why `fetchpatch` didn't work, that stymied me quite a while when writing this :laughing:)
