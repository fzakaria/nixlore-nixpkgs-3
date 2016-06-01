From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fails to build on darwin
Date: Wed, 01 Jun 2016 00:48:34 +0000
Message-ID: <15881.c222863243@nixpkgs.nixlore.dev>
In-Reply-To: <15881@nixpkgs.nixlore.dev>
References: <15881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15881#issuecomment-222863243
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll go ahead and revert it, but I'll need a Darwin user to fix it for me (since I can't test).

Actually, nobody should try to resurrect that patch. It goes against the CMake philosophy. The CMake philosophy is probably wrong, but it's our job to conform.
