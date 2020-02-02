From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.btrfs.autoScrub: running scrub prevents system shutdown
Date: Sun, 02 Feb 2020 12:17:21 +0000
Message-ID: <79017.c581129862@nixpkgs.nixlore.dev>
In-Reply-To: <79017@nixpkgs.nixlore.dev>
References: <79017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79017#issuecomment-581129862
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp 
> Also I think this is a great thing to add a NixOS VM test for

While I'd love to have some tests for this, these may not be so easy: We need a filesystem large enough that the scrubbing doesn't immediately finish before the shutdown is initiated.
