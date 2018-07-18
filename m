From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Wed, 18 Jul 2018 12:35:18 +0000
Message-ID: <43498.c405915206@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-405915206
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this `strictDeps = false` issue attempted to be worked around in Haskell infrastructure? If just plain `strictDeps = false` causes inappropriate things to happen then the bug is in stdenv, not Haskell infra.
