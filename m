From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Provide a way for full `set -x` debugging
Date: Wed, 20 Sep 2017 01:07:44 +0000
Message-ID: <29580.c330715949@nixpkgs.nixlore.dev>
In-Reply-To: <29580@nixpkgs.nixlore.dev>
References: <29580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29580#issuecomment-330715949
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I didn't know of either of those. Thanks, they look quite useful! There's still a need to debug the code before any the phases (say with all my changes to `findInputs` in https://github.com/NixOS/nixpkgs/pull/26805), though, and for this I think `set -x` is still useful. The two you mention are definitely better for debugging packages most of the time, however :).
