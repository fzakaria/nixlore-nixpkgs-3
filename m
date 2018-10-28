From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various security issues
Date: Sun, 28 Oct 2018 10:22:03 +0000
Message-ID: <49150.c433692525@nixpkgs.nixlore.dev>
In-Reply-To: <49150@nixpkgs.nixlore.dev>
References: <49150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49150#issuecomment-433692525
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I had a pull request for sddm 0.18 since july: https://github.com/NixOS/nixpkgs/pull/43978
We did not merge it, because it breaks the `plasma5` tests. Did that test works for you? For me locally it still fails with your commit.
