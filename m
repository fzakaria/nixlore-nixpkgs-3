From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable: error - disabled experimental feature
Date: Wed, 18 Mar 2020 14:49:14 +0000
Message-ID: <80332.c600666722@nixpkgs.nixlore.dev>
In-Reply-To: <80332@nixpkgs.nixlore.dev>
References: <80332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80332#issuecomment-600666722
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI the same error is happening on activation of NixOS system after rebuild. The activation step fails:

```
> sudo nixos-rebuild switch
[sudo] password for mark: 
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
error: experimental Nix feature 'nix-command' is disabled
Activation script snippet 'nix' failed (1)
reloading user units for sddm...
reloading user units for mark...
setting up tmpfiles
warning: error(s) occurred while switching to the new configuration
```

I do not understand what in my configuration is using this experimental hidden feature. Probably nothing?
