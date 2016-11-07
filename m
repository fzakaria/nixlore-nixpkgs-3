From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't log network rejects to console on NixOS ISO
Date: Mon, 07 Nov 2016 13:18:54 +0000
Message-ID: <19764.c258833065@nixpkgs.nixlore.dev>
In-Reply-To: <19764@nixpkgs.nixlore.dev>
References: <19764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19764#issuecomment-258833065
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my NixOS install I use `networking.firewall.logRefusedConnections = false` in configuration.nix to squelch these from spamming constantly, perhaps that should be the default?

Sounds like the real issue is it's logging to your console, interrupting your workflow, which definitely should only be done for critical problems per suggestions by @jokogr.
