From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add sub-section for the nixpkgs manual Haskell section
Date: Thu, 21 Jun 2018 20:05:45 +0000
Message-ID: <41600.c399226079@nixpkgs.nixlore.dev>
In-Reply-To: <41600@nixpkgs.nixlore.dev>
References: <41600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41600#issuecomment-399226079
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @chris-martin for the notes and thanks for your patience on my reply.

1. I added the note that `developPackage` could be used as a simplified stack.yaml replacement.
2. Yes, I made the correction, that is right (`++` instead of `//`).
3. I tried to explain the rationale for when you would need to override the derivation returned from `developPackage` to add `buildInputs` (when your package directly depends on those buildInputs, not just transitively).
