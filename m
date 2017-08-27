From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modified `findInputs` breaks backward compatibility
Date: Sun, 27 Aug 2017 19:52:37 +0000
Message-ID: <28600.c325220332@nixpkgs.nixlore.dev>
In-Reply-To: <28600@nixpkgs.nixlore.dev>
References: <28600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28600#issuecomment-325220332
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie I don't understand

> Could backward compatibility be respected please?

No one is trying to break things, but it's hard with nixpkgs because there is no agreement as to which interfaces are public/stable.

> User space is now broken, with this mentality it means building on nixos is a complete nonstarter.

What userspace? Unless I'm missing something, all uses of `findInputs` in nixpkgs at least have been upgraded. You mean of Fractalide?
