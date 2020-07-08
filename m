From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the docker daemon
Date: Wed, 08 Jul 2020 17:26:16 +0000
Message-ID: <47201.c655653414@nixpkgs.nixlore.dev>
In-Reply-To: <47201@nixpkgs.nixlore.dev>
References: <47201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47201#issuecomment-655653414
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karthikiyengar I don't know of any problem running the nix-packaged docker daemon on a non-NixOS system, but you will end up configuring it in a very different way, because the nixified configuration options mentioned above are specific to the NixOS module system.
