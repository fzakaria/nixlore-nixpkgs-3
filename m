From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable channels have not been updated in over 10 days
Date: Wed, 26 Dec 2018 17:09:41 +0000
Message-ID: <52929.c449995158@nixpkgs.nixlore.dev>
In-Reply-To: <52929@nixpkgs.nixlore.dev>
References: <52929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52929#issuecomment-449995158
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, nixos-unstable seem to have been broken for one reason or another a while (though there's this eval https://hydra.nixos.org/build/86233229#tabs-constituents where I suspect the failing job was restarted, but the success not picked up).

The nixpkgs-unstable unstable job have been green a few times recently though: https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-status (as I understand it the nixpkgs-unstable channel should advance when this job passes, though I might be mistaken here).
