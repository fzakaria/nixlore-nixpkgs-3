From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Sat, 16 Sep 2023 07:21:46 +0000
Message-ID: <65860.c1722162040@nixpkgs.nixlore.dev>
In-Reply-To: <65860@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#issuecomment-1722162040
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaelCTS Hello, first of all I want to note that 4 year old pull requests aren't a support forum. For support please turn to support channels such as Matrix or Discourse mentioned here: https://nixos.org/community/

Then second of all, if you read what you have written in your config it should be fairly obvious why you get fluxbox and not surf-display since... you have fluxbox enabled and surf-display disabled.

I personally haven't had the need for surf-display for a couple of years so I'm a bit unsure of the current state. But I would expect that it works.
