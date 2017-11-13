From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft: manual configuration needed
Date: Mon, 13 Nov 2017 09:33:04 +0000
Message-ID: <30592.c343862164@nixpkgs.nixlore.dev>
In-Reply-To: <30592@nixpkgs.nixlore.dev>
References: <30592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30592#issuecomment-343862164
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i read the server definition correctly, on nixos the port is fixed - at least from a `configuration.nix` point of view.
the only way to "fix" this in my opinion is to be able to specify a `server.properties`-file in `configuration.nix`. do you have a better suggestion? should i try to implement this if i have time?
