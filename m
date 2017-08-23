From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils/coreutils
Date: Wed, 23 Aug 2017 20:19:43 +0000
Message-ID: <28114.c324450684@nixpkgs.nixlore.dev>
In-Reply-To: <28114@nixpkgs.nixlore.dev>
References: <28114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28114#issuecomment-324450684
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I created a first working version which compiles on my machine ( `17.09pre112899.129f8d7e99 (Hummingbird)`): https://gist.github.com/Ma27/4390346ededcb41ddd9347b620ec2490

Unfortunately I had to use an older revision since the latest revisions require language features from Rust 1.19 and I'll have to bump it in nixpkgs before using the latest revision, after that I'll open a PR :-)
