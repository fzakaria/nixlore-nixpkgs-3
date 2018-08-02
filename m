From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 3.8, 3.9, 4: WIP split out compiler-rt for other versions
Date: Thu, 02 Aug 2018 16:00:26 +0000
Message-ID: <44206.c409978276@nixpkgs.nixlore.dev>
In-Reply-To: <44206@nixpkgs.nixlore.dev>
References: <44206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44206#issuecomment-409978276
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer well on the other hand we already did this with the far more important LLVMs, without downstream issues IIRC, so if I can debug the two build failures here (I got locally) it should be a master-only PR that gets everything into a consistent state for the release.
