From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: Propagate build inputs, add $LDFLAGS
Date: Mon, 07 Oct 2019 01:11:16 +0000
Message-ID: <70466.c538808565@nixpkgs.nixlore.dev>
In-Reply-To: <70466@nixpkgs.nixlore.dev>
References: <70466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70466#issuecomment-538808565
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno You need to document the issue better. What doesn't work? How does it not work?
I can't reproduce the issue as described:

> Some examples weren't working.

Everything I've tried compiles for me as long as I use
`nix-shell -p vlang -p glfw -p freetype -p openssl`
