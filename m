From: "nmikhailov" <nmikhailov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Thu, 12 Mar 2015 14:14:52 +0000
Message-ID: <6768.c78486977@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78486977
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's correct
On Mar 12, 2015 8:12 PM, "lethalman" notifications@github.com wrote:

> Oh I guess the file in the nix store must have inheritable caps set :( So
> execve wrapper with effective+inheritable caps, and the nix store program
> with inheritable caps.... as far as I understand.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78486479.
