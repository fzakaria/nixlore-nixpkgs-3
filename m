From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/docbook-xsl: update to 1.78.1
Date: Fri, 08 Nov 2013 11:36:53 +0000
Message-ID: <1069.c28056794@nixpkgs.nixlore.dev>
In-Reply-To: <1069@nixpkgs.nixlore.dev>
References: <1069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1069#issuecomment-28056794
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't put it in stdenv-updates, which is intended for (as the name indicates) updates to stdenv :-)

Unless there is some reason to think 1.78.1 will break lots of packages, I'm fine with updating it in master.
