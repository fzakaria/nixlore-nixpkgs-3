From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing dependencies in Haskell environment for clash-prelude
Date: Mon, 30 Nov 2015 13:03:40 +0000
Message-ID: <11334.c160622102@nixpkgs.nixlore.dev>
In-Reply-To: <11334@nixpkgs.nixlore.dev>
References: <11334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11334#issuecomment-160622102
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic builder does not use a `ghcWithPackages` environment to compile Haskell packages, so the build environment looks quite different from what you get in the `env` attribute.
