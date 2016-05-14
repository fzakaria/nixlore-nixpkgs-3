From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Linux API headers to those of the default NixOS kernel
Date: Sat, 14 May 2016 11:20:42 +0000
Message-ID: <15449.c219214936@nixpkgs.nixlore.dev>
In-Reply-To: <15449@nixpkgs.nixlore.dev>
References: <15449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15449#issuecomment-219214936
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I think a program has to use an API that doesn't exist on older kernels for it to crash; given that it's backwards compatible, I'd imagine that symbols available in both versions would have the same signature.
