From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 10 May 2020 13:42:15 +0000
Message-ID: <87369.c626330038@nixpkgs.nixlore.dev>
In-Reply-To: <87369@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#issuecomment-626330038
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To address the earlier comment about the plugin system: via the web interface additional search paths can be added for remotes, and the default ones that come with the installer are put into the nix store. Since this service is now running as the user, the configuration ends up in $HOME/.urserver and can be updated manually. So maybe this is not as declarative as one would ideally like, but I don't think it should be a showstopper to be honest. I use the remote pretty much only as something to move my mouse with the basic remote, so I also have no experience with expanding it myself.
