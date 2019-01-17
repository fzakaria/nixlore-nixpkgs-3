From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Thu, 17 Jan 2019 05:30:38 +0000
Message-ID: <54150.c455047799@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-455047799
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is not clear to me how should we handle locking – do we allow users to change the keys set through the module? Do we add lock control in the module?

I'd think if someone declared a key in the module that they'd want it to not change.

Though reading https://wiki.gnome.org/Projects/dconf/SystemAdministrators
>  Presently (as of dconf 0.7.4) lockdown is only supported on a per-key basis. Put another way: you may not yet lock entire subpaths. This is for performance reasons, but there are plans to address this in future releases.

So the lockdown feature needs improvement.
