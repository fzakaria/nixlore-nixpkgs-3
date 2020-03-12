From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS/auto-upgrade: Add optional randomized delay
Date: Thu, 12 Mar 2020 15:45:07 +0000
Message-ID: <81214.c598260373@nixpkgs.nixlore.dev>
In-Reply-To: <81214@nixpkgs.nixlore.dev>
References: <81214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81214#issuecomment-598260373
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @buckley310 I'm just wondering: are you doing this because you are upgrading several machines (maybe a lot)?
> 
> Thanks.

Not at the moment. However, since as of 20.03 you can add Nixos to Active Directory without any patches, I've been trying it in a couple of places at work, and if we ever did end up with a whole bunch of them, I would want this setting available.
