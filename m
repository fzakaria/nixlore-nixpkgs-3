From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Mon, 10 Oct 2016 20:36:15 +0000
Message-ID: <18660.c252738957@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-252738957
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think right after the 16.09 release is a good time to get this in since it's a replacement for (most uses of) `overrideDerivation`, allowing time before the next release to update references in the code and docs, etc.

I'm also looking for feedback on the documentation I added.
