From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtetrinet: init at 0.7.11
Date: Wed, 15 Nov 2017 05:51:48 +0000
Message-ID: <31688.c344493150@nixpkgs.nixlore.dev>
In-Reply-To: <31688@nixpkgs.nixlore.dev>
References: <31688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31688#issuecomment-344493150
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs `export GCONF_DISABLE_MAKEFILE_SCHEMA_INSTALL=1` to prevent a wall of warnings during install. I've commited that and various style fixes in https://github.com/NixOS/nixpkgs/commit/3dded417f6510641fb0c0011cc1243608a9f0e9f.

I expect the authors of pull requests to explain why git revision is not the tag with the version, especially when it differs from the tag with the version; but in this case it seems somewhat acceptable.
