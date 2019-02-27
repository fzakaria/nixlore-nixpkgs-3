From: "JorelAli" <JorelAli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixing incompatible Qt library (version 0x50902) with this library (version 0x50901)
Date: Wed, 27 Feb 2019 17:16:54 +0000
Message-ID: <30551.c467950248@nixpkgs.nixlore.dev>
In-Reply-To: <30551@nixpkgs.nixlore.dev>
References: <30551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-467950248
X-GitHub-Login: JorelAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few days ago, I messed with `nix-channel` and now _qutebrowser_ and _ghostwriter_ both have this qt issue.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 18.09.2266.aabc61049c0 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2266.aabc61049c0"`
 - channels(jorel): `"nixpkgs-19.03pre169106.1a88aa9e0cd"`
 - nixpkgs: `/home/jorel/.nix-defexpr/channels/nixpkgs`

The 'fix' for these have been installing it via `nix-env` instead of having them in my `configuration.nix`, however after trying to install `sqlitebrowser`, the issue hasn't fixed itself (using either `nix-env -i` or having it in my `configuration.nix` file)
