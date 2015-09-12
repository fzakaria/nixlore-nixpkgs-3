From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild switch" (seemingly) kills networking
Date: Sat, 12 Sep 2015 21:46:43 +0000
Message-ID: <9821.c139821933@nixpkgs.nixlore.dev>
In-Reply-To: <9821@nixpkgs.nixlore.dev>
References: <9821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9821#issuecomment-139821933
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, is the activation script not actually showing everything being
triggered to restart? It doesn't seem right that docker and polkit changing
would break networking.

On Sat, Sep 12, 2015, 14:28 lethalman notifications@github.com wrote:

> @wkennington https://github.com/wkennington reloading doesn't break
> anything, maybe you thought restarting?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9821#issuecomment-139820909.
