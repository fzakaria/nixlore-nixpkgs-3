From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Provide a way for full `set -x` debugging
Date: Wed, 20 Sep 2017 01:22:27 +0000
Message-ID: <29580.c330718010@nixpkgs.nixlore.dev>
In-Reply-To: <29580@nixpkgs.nixlore.dev>
References: <29580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29580#issuecomment-330718010
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may also consider a more generic alternative: to evaluate an arbitrary value in `setup.sh`, e.g. `eval "$NIX_DEBUG_STDENV_SETUP"`.
