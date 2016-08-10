From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra module: bad command line switches
Date: Wed, 10 Aug 2016 13:48:53 +0000
Message-ID: <17624.c238871922@nixpkgs.nixlore.dev>
In-Reply-To: <17624@nixpkgs.nixlore.dev>
References: <17624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17624#issuecomment-238871922
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k0001 this was broken due to Catalyst bump. See duplicated https://github.com/NixOS/nixpkgs/issues/16074 - I don't know how to best fix this as `-f` switch might have an impact. If someone has time to fix it, I'd be very happy :)
