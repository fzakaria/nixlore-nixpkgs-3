From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 19:44:32 +0000
Message-ID: <31567.c343761823@nixpkgs.nixlore.dev>
In-Reply-To: <31567@nixpkgs.nixlore.dev>
References: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567#issuecomment-343761823
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool!

Can I suggest that you
1) Add yourself to lib/maintainers.nix in a separate commit (just force push the rebased branch)
2) git tag / release your projects and update the Nix files to refer to the tag/version instead of an (arbitrary) commit.
