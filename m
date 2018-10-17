From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.7.1 -> 4.8.1
Date: Wed, 17 Oct 2018 10:19:13 +0000
Message-ID: <48579.c430573581@nixpkgs.nixlore.dev>
In-Reply-To: <48579@nixpkgs.nixlore.dev>
References: <48579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48579#issuecomment-430573581
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`#include <immintrin.h>` looks like a x86 specific header. We probably should disable aarch64.
