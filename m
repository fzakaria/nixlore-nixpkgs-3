From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.influxdb service requires java ?
Date: Wed, 10 Apr 2019 15:34:15 +0000
Message-ID: <59124.c481741648@nixpkgs.nixlore.dev>
In-Reply-To: <59124@nixpkgs.nixlore.dev>
References: <59124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59124#issuecomment-481741648
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp: Unfortunately `wyh-depends` only supports run-time dependencies, so the link in question wouldn't be observable with this command. See also the linked issue https://github.com/NixOS/nix/issues/1918 for context. I'd love to see that functionality in `why-depends`.
