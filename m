From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: Alias self to res, deprecating self
Date: Mon, 03 Dec 2018 21:18:33 +0000
Message-ID: <51401.c443873883@nixpkgs.nixlore.dev>
In-Reply-To: <51401@nixpkgs.nixlore.dev>
References: <51401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51401#issuecomment-443873883
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 When switching, some hashes change, so it's not guaranteed to work.
Even though I don't expect things to break, it's still good to separate the concerns.
This pr only fixes the naming. I suppose a follow-up pr/prs can improve the way these packages are structured.
