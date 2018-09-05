From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 05 Sep 2018 20:48:56 +0000
Message-ID: <45717.c418876404@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-418876404
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To expand a bit: The current cross-compilation infrastructure was merged on the premise that it wouldn't affect users who don't care about cross-compilation, but being forced to write `stdenv.buildPlatform.system` *does* affect them.
