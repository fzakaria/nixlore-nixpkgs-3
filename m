From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build hscolourBootstrap on darwin
Date: Tue, 05 Aug 2014 17:14:28 +0000
Message-ID: <3436.c51229073@nixpkgs.nixlore.dev>
In-Reply-To: <3436@nixpkgs.nixlore.dev>
References: <3436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3436#issuecomment-51229073
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks, that was it exactly.  I had people wipe their ghc installation, and reinstall using `--option build-use-substitutes false` and all was well.
