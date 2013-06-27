From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinality breaks some fonts in Firefox
Date: Thu, 27 Jun 2013 11:38:54 +0000
Message-ID: <663.c20112674@nixpkgs.nixlore.dev>
In-Reply-To: <663@nixpkgs.nixlore.dev>
References: <663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/663#issuecomment-20112674
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've set the default hinting style to "slight" as suggested in vcunat's link, which fixes the problem.

@bluescreen303 I've never had font problems with Firefox specifically. And you can't blame Firefox for not being compatible with an unofficial third-party patch to freetype.
