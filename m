From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Wed, 09 Nov 2016 16:12:53 +0000
Message-ID: <18660.c259453468@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-259453468
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think silently changing what `overrideDerivation` does is a good idea, and I never liked that name anyways. 

Also, what's the benefit of the `self: super:` idiom here? I've never felt the urge to use a self argument when doing overrides, usually just `oldAttrs: rec { ... }` works for me.
