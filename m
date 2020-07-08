From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] specialisation: replace nesting with named configurations
Date: Wed, 08 Jul 2020 19:39:17 +0000
Message-ID: <81848.c655716001@nixpkgs.nixlore.dev>
In-Reply-To: <81848@nixpkgs.nixlore.dev>
References: <81848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81848#issuecomment-655716001
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how feasible this is to implement, but it'd be very useful if `nixos-rebuild switch` kept the current specialization. Currently, I have to do `nixos-rebuild boot` and then manually switch.
