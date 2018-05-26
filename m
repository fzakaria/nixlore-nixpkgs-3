From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicati: add port and datafolder options
Date: Sat, 26 May 2018 03:03:53 +0000
Message-ID: <41057.c392231303@nixpkgs.nixlore.dev>
In-Reply-To: <41057@nixpkgs.nixlore.dev>
References: <41057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41057#issuecomment-392231303
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having configuration options is always a good idea of course, but isn't the datafolder just used for storing the internal state in which it really doesn't matter where it goes, no?

While you're at it, please make the interface on which it listens configurable instead of the current ```any```. Having it listen on all interfaces seems like a security issue waiting to happen.
