From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.0.1 for Android
Date: Wed, 31 Aug 2016 03:20:54 +0000
Message-ID: <18107.c243647504@nixpkgs.nixlore.dev>
In-Reply-To: <18107@nixpkgs.nixlore.dev>
References: <18107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18107#issuecomment-243647504
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting compiler is able to compile source code to object files, but not to link them to the final binary. I'm getting an
    `unsupported ELF machine number 0`
error.

Adding the correct linker path to the configurePhase didn't change anything.

So I guess this patch is not ready :D
