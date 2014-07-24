From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix binutils build on osx
Date: Thu, 24 Jul 2014 19:43:42 +0000
Message-ID: <3362.c50067809@nixpkgs.nixlore.dev>
In-Reply-To: <3362@nixpkgs.nixlore.dev>
References: <3362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3362#issuecomment-50067809
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I didn't think binutils needed to build at all on darwin.  Which package are you trying to build which is bringing this in?  As far as I know, you'll get an error on the `-static-libgcc` flag, as it doesn't exist (at least this is my recollection).
