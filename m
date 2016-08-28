From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.updateName: use a different mechanism
Date: Sun, 28 Aug 2016 12:06:56 +0000
Message-ID: <9203.c242971262@nixpkgs.nixlore.dev>
In-Reply-To: <9203@nixpkgs.nixlore.dev>
References: <9203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9203#issuecomment-242971262
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should rather use a fixed point to do such modifications instead of overriding derivation attributes once they've been computed.
