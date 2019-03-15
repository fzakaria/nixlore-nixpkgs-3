From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Fri, 15 Mar 2019 04:09:29 +0000
Message-ID: <57017.c473152056@nixpkgs.nixlore.dev>
In-Reply-To: <57017@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#issuecomment-473152056
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I've been using this on top of my normal branch and not the exact tree here, and there are many reasons I'd be seeing different behavior-- but MOSTLY the bits that turn out well I send upstream so I don't think I'm sitting on anything relevant.

The most obvious difference is I'm using the rust 1.33 updates from our staging branch-- and I don't know what changed in 1.33 but "fixing things that cause crashes" sounds plausible enough to check it out ;).

When my builders have a chance I'll try the tree here and maybe on a few machines... heisenbug is lame!
