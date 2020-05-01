From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: update generated runtime dependencies
Date: Fri, 01 May 2020 14:46:44 +0000
Message-ID: <86358.c622417406@nixpkgs.nixlore.dev>
In-Reply-To: <86358@nixpkgs.nixlore.dev>
References: <86358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86358#issuecomment-622417406
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, I just ran into this while trying to upgrade 20.03.

Does it only affect zenity or are there other packages also affected?

I spot checked a few of 20.03's derivations and, while most of my samples weren't in Steam's repos anymore, they were still available on the abbradar mirror.

Is there any reason why we don't backport changes to runtime-generated.nix to stable in general? (8bd3cf22c2b7f42c4e30b81c5d9c7dcc57d43b92, 877baac95becce52d898642bda8d8d9ade3bd542 and 467a987f0be457683001c38c24c50aa71f58ae4b)
