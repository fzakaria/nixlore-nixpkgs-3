From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI version 2
Date: Wed, 24 Jun 2020 14:31:12 +0000
Message-ID: <80956.c648857157@nixpkgs.nixlore.dev>
In-Reply-To: <80956@nixpkgs.nixlore.dev>
References: <80956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80956#issuecomment-648857157
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I spun my wheel locally trying to get something to work. I don't seem to grok the nix ecosystem enough yet. I'm gonna give another try this weekend when I find some time.
> 
> I'd love if someone else gets to this too.

I am also interested in having this package available in nixpkgs but have not yet contributed before.

I have an overlay working here with a slightly more recent version of awscli 2:
https://github.com/davegallant/dotfiles/blob/acf8681cf40742d185315e6703b439ba36dfabcd/.config/nixpkgs/overlays/awscli2.nix

**EDIT:** Took a stab at a derivation.
