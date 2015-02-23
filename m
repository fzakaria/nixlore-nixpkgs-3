From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: remove broken default 'config'
Date: Mon, 23 Feb 2015 08:36:12 +0000
Message-ID: <6512.c75505617@nixpkgs.nixlore.dev>
In-Reply-To: <6512@nixpkgs.nixlore.dev>
References: <6512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6512#issuecomment-75505617
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Bjørn Forsman (2015-02-22 13:53:05)

> @garbas: And you agree that a default config is "impossible" for HAProxy?
> 
> Do you think there is any benefit in configuring haproxy.conf with multiple
> nixos options, rather than having the user provide the full text contents of
> that file? I haven't used haproxy before, so I don't know all its "knobs", and
> whether some parts of it will benefit from nixos options. My first impression
> is that it is less confusing if we just tell users to provide the plain text
> config themselves. (That way the upstream documentation can be used directly.)

there is no default haproxy.

what we could do (as we do for other modules) is to provide some nice
configuration options which would make sure sensible defaults are set. but also
there should be an option to just specify your own custom config.

whatever you do its fine with me :)

## 

Rok Garbas - http://www.garbas.si
