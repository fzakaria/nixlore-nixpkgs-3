From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup: Process dependencies before dependents
Date: Thu, 16 Nov 2017 16:42:43 +0000
Message-ID: <31414.c344982785@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414#issuecomment-344982785
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of now-merged https://github.com/NixOS/nixpkgs/pull/31723, which was part of this. I doubt that will fix this, but if it does, great, and if it doesn't, the build will fail quickly so that not too many resources were wasted.
