From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Binutils-wrapper: Init by refactoring out of cc-wrapper
Date: Thu, 07 Sep 2017 10:57:31 +0000
Message-ID: <28557.c327766210@nixpkgs.nixlore.dev>
In-Reply-To: <28557@nixpkgs.nixlore.dev>
References: <28557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28557#issuecomment-327766210
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted this in ec8d41f08c95cff79ccb28132146226f4f75c6fe because I really don't want yet another mass rename like `NIX_GCC` -> `NIX_CC`, especially when the motivation isn't particular clear to me ("enforce proper layering between binutils and the C compiler" is a bit vague to me).
