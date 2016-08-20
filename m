From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable not being updated
Date: Sat, 20 Aug 2016 17:53:57 +0000
Message-ID: <17866.c241214122@nixpkgs.nixlore.dev>
In-Reply-To: <17866@nixpkgs.nixlore.dev>
References: <17866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17866#issuecomment-241214122
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to https://github.com/NixOS/nixos-channel-scripts/commit/ab086b22efb4865c2b9180bff1d17aa46f64da70

To quote @edolstra from IRC:

```
15:17:49        niksnut | domenkozar: looks like the programs.sqlite generation is barfing                                                              │ alanz
15:17:50        niksnut | Aug 19 12:25:00 webserver update-nixos-unstable-small-start[30523]: error: this derivation has bad ‘meta.outputsToInstall’  
```
