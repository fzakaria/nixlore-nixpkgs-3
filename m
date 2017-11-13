From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup: Process dependencies before dependents
Date: Mon, 13 Nov 2017 06:10:22 +0000
Message-ID: <31414.c343823367@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414#issuecomment-343823367
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm the darwin error is seems to be https://github.com/Andersbakken/rtags/issues/937#issuecomment-293459813, a problem with `#include_next` and the incnlude order. Unclear what the Linux problem is; I'm guessing it has to do with `crt0` or similar.

My last attempt did not work as well as I thought...
