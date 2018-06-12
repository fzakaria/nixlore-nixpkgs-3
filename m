From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] some overrideDerivation cleanups
Date: Tue, 12 Jun 2018 09:55:50 +0000
Message-ID: <41732.c396534339@nixpkgs.nixlore.dev>
In-Reply-To: <41732@nixpkgs.nixlore.dev>
References: <41732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41732#issuecomment-396534339
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no harm in replacing `lib.overrideDerivation` to `.overrideAttrs`, that doesn't make situation "worse". The one that introduces can be rewritten to not introduce.
