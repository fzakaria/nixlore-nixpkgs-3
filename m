From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Thu, 20 Oct 2016 08:32:29 +0000
Message-ID: <19508.c255042938@nixpkgs.nixlore.dev>
In-Reply-To: <19508@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#issuecomment-255042938
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fridh assuming the home-assistant binary installs using --user, shouldn't both python modules in the store and local user modules be available?

If you check `sys.path` of the interpreter, you'll see that it doesn't check any user site packages.

> Would you (the collective nix(os) maintainers be open to moving that repository under the main NixOS github organization if we handle changes similarly to nixpkgs (ie, only trusted project members can merge)? That should enable us to ship modules that cannot make it into the main repository but still be of the same high standard.

I think at some point it might make sense to put such repo's together under one umbrella.
