From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-cli: init v3.2.0
Date: Tue, 09 Oct 2018 02:36:14 +0000
Message-ID: <48030.c428039998@nixpkgs.nixlore.dev>
In-Reply-To: <48030@nixpkgs.nixlore.dev>
References: <48030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48030#issuecomment-428039998
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review @c0bw3b. I tend not to edit things that have been auto-generated (in this case, the `*.nix` are generated with `generate.sh` in the same directory.

But, obviously I don't think the cases you've found are good changes.

@svanderburg Can you weigh in on this? Is there a reason that these would be getting switched to `http` rather than `https`? Should I manually undo those changes and leave them as HTTPS? Is there an upstream issue for `node2nix` that covers this case?

Thanks all.
