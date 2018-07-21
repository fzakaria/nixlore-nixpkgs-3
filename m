From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Sat, 21 Jul 2018 07:16:31 +0000
Message-ID: <43825.c406776774@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406776774
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I mean that a Haskell package declares a dependency on some C library, then at build time compiles and runs some standalone C code that requires that library. With this solution the C program wouldn't link.
