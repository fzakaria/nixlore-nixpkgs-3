From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Node2nix doesn't support the `nodejs-13_x` packageset
Date: Thu, 20 Feb 2020 15:22:07 +0000
Message-ID: <78044.c589114753@nixpkgs.nixlore.dev>
In-Reply-To: <78044@nixpkgs.nixlore.dev>
References: <78044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78044#issuecomment-589114753
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think it would make sense. 

I also think we mostly need somebody taking ownership of the nixpkgs nodejs packageset. I'm not really familiar with this environment nor up to this task.

If nobody shows up, maybe dropping the whole packageset from nixpkgs and rather use a per-software derivation fetching its own deps might make sense.
