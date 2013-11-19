From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Awesome: fix issue with awesome-client, add expression for 3.5
Date: Tue, 19 Nov 2013 09:18:42 +0000
Message-ID: <1212.c28775562@nixpkgs.nixlore.dev>
In-Reply-To: <1212@nixpkgs.nixlore.dev>
References: <1212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1212#issuecomment-28775562
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Nov 17, 2013 at 02:45:12AM -0800, lovek323 wrote:

> Excerpts from viric's message of 2013-11-17 10:39:17 +0000:
> 
> > Maybe the best is to make the 3.5 default, and allow to set 3.4 apart?
> > Otherwise new people may now start using the 3.4.
> 
> Yes, I agree. I have made those changes.

I think the best is to have a 3.4 file, and default.nix with 3.5.
Additionaly, I'd leave only the awesome nixos module. People can set awesome 3.4
via packageOverrides easily.
