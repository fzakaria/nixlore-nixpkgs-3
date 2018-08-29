From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Wed, 29 Aug 2018 14:26:30 +0000
Message-ID: <45744.c416973442@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-416973442
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. this should probably be targeting the `staging` branch (cc @vcunat)
2. "This is an optional parameter that most people won't want on most of the time." not sure that is really true, but I think it is smart to leave it off by default for now.
3. cc @edolstra will Hydra be unhappy about an increase of metrics being created?
