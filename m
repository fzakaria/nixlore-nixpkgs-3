From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add armv7l-linux to mesaPlatforms
Date: Thu, 11 Feb 2016 08:49:29 +0000
Message-ID: <12900.c182769903@nixpkgs.nixlore.dev>
In-Reply-To: <12900@nixpkgs.nixlore.dev>
References: <12900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12900#issuecomment-182769903
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I have no idea, but funny enough, mesa.meta.platforms is defined
as

platforms = stdenv.lib.platforms.mesaPlatforms;

It looks like somebody tried to avoid explicit mesa dependency?
