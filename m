From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Sun, 15 Jul 2018 13:40:48 +0000
Message-ID: <43559.c405092839@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-405092839
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman I agree it may be changed, but note that it should rather be done in https://github.com/NixOS/nixpkgs/pull/32629 and fix the GCC flag pollution properly 

@angerman I couldn't compile `cachix` on darwin with your lib fixes, sorry but I forgot to record the error (even after fixing reminaing lib references in generic-builder)
