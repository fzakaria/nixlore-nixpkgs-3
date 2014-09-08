From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] original stdenv modularization
Date: Mon, 08 Sep 2014 20:38:11 +0000
Message-ID: <4003.c54883296@nixpkgs.nixlore.dev>
In-Reply-To: <4003@nixpkgs.nixlore.dev>
References: <4003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4003#issuecomment-54883296
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The _PATH is still necessary, check the `addToSearchPath _PATH` lines.
