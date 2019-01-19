From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sat, 19 Jan 2019 16:17:06 +0000
Message-ID: <48637.c455793414@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-455793414
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now i have disabled enough packages to build it.
> I can confirm that issue 4 is fixed and it generally works!

Great, we shouldn't be too far of then from getting this in.
If you can, ping me in #nixos if something jarring occurs.

> I noticed that the display brightness setting has no effect.

I'm thinking the major pain point we have here is power management.
You may also run into https://github.com/NixOS/nixpkgs/issues/14168 as we're also affected by it.
