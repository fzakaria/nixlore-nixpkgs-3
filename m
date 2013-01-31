From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builders should use ${stdenv.shell} instead of /bin/sh
Date: Thu, 31 Jan 2013 17:55:41 +0000
Message-ID: <183.c12955439@nixpkgs.nixlore.dev>
In-Reply-To: <183@nixpkgs.nixlore.dev>
References: <183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183#issuecomment-12955439
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a patch somewhere that runs patchShebangs on the source tree before configurePhase (as suggested by @civodul a while back). I'll add it after the next stdenv merge.
