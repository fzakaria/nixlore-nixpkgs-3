From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Thu, 19 Feb 2015 22:41:54 +0000
Message-ID: <6447.c75154481@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-75154481
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I'm not sure I understand @copumpkin's concern. Is the contention that one should never run a nix-built executable outside of nix-shell or an environment with that executable installed in it? So if I have GHC installed in my environment, I should also have the clang it knows of in my environment in order to use GHC?
