From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icr: 0.5.0 -> 0.6.0
Date: Wed, 15 May 2019 08:19:43 +0000
Message-ID: <61156.c492555901@nixpkgs.nixlore.dev>
In-Reply-To: <61156@nixpkgs.nixlore.dev>
References: <61156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61156#issuecomment-492555901
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the late reply guys. 

> but I guess it was done on purpose, to allow using icr with different crystal version, not just a fixed one.

Indeed. Although an argument can of course also be made for having it work out of the box. I'll open a PR to remove the wrapper.
