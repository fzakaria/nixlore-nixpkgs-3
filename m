From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/znc: Fix regressions introduced in #45470
Date: Sat, 20 Oct 2018 19:15:15 +0000
Message-ID: <48756.c431610271@nixpkgs.nixlore.dev>
In-Reply-To: <48756@nixpkgs.nixlore.dev>
References: <48756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48756#issuecomment-431610271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(@sjau is referring to the `SSLCertFile` option they put into the `extraZncConf` option)

I tested the `uriPrefix` fix myself, behaves like originally intended.
