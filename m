From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow any hash function for some git-based fetch* derivations
Date: Mon, 02 May 2016 15:33:59 +0000
Message-ID: <15139.c216269336@nixpkgs.nixlore.dev>
In-Reply-To: <15139@nixpkgs.nixlore.dev>
References: <15139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15139#issuecomment-216269336
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to use overrideDerivation (like fetchzip utilizes fetchurl) and thus support any hash that's supported by the underlying fetchurl?
