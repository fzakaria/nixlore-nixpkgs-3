From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Sat, 21 Jul 2018 10:50:34 +0000
Message-ID: <43825.c406787544@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406787544
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like this approach as well, because it builds on hacks of hacks. I'd rather see stdenv rebuild where we make binutils setup-hook idempotent. I'm going to give that a go.
