From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] crystal: use llvm 10 exclusively
Date: Sat, 18 Apr 2020 20:29:10 +0000
Message-ID: <85445.c615941637@nixpkgs.nixlore.dev>
In-Reply-To: <85445@nixpkgs.nixlore.dev>
References: <85445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85445#issuecomment-615941637
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far this has been working well for me, Ideally I'd always like to use the latest version of LLVM, but there's no good alias available.
For now we can update it manually (if I don't forget about it).

Since we always depend on LLVM anyway, I don't think we should use a different stdenv at all.

@peterhoeg
