From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sun, 12 Jan 2014 03:26:39 +0000
Message-ID: <1407.c32114238@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-32114238
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas: I split them up. I have also added more options.

i do not know how to access config.kippo options inside the build derivation, so as it is it will not work with just nix-env -i kippo, one must copy the required read/write files and directories to the proper locations.  Using the services.kippo.enable and options works like a charm. (hence my desire to keep it in just the service file)

If anyone can help me fix the build (default.nix) to access the config.kippo options, that would be great and i would learn something.
