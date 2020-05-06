From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect rendering of services.picom.settings in configuration.nix man page
Date: Wed, 06 May 2020 08:38:08 +0000
Message-ID: <86402.c624516647@nixpkgs.nixlore.dev>
In-Reply-To: <86402@nixpkgs.nixlore.dev>
References: <86402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86402#issuecomment-624516647
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I have fixed Picom but this is a general problem, unfortunately.
I have found two other options with a more or less crazy type:

- `services.clight.settings`

- `services.pdns-recursor.settings` (my bad)

and about a dozen options with "ss" by looking for `Type: .+ of \w+ss` in `configuration.nix(5)`.
