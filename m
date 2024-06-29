From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Sat, 29 Jun 2024 01:27:31 +0000
Message-ID: <78535.c2197820895@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-2197820895
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this bug definitely went away for a while, or else there are conditions under which it doesn't manifest (perhaps it doesn't break unless the existing CUPS config changes?)

anyway, it's a problem again for me in 24.05, just in case mentioning that is useful to diagnosis or prioritization
