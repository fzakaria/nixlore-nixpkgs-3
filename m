From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do functors work?
Date: Mon, 23 Nov 2015 20:02:29 +0000
Message-ID: <11233.c159047446@nixpkgs.nixlore.dev>
In-Reply-To: <11233@nixpkgs.nixlore.dev>
References: <11233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11233#issuecomment-159047446
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy that won't produce any derivation with `nix-build`. So my definition of "work" here is, nix build should not stop at function/set encountered, but check generically if it's callable.
