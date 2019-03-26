From: "louis-frayser" <louis-frayser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When installing Plasma/KDE, user-manager and accountsservice are not installed, therefore the user manager in settings does not work
Date: Tue, 26 Mar 2019 18:59:39 +0000
Message-ID: <55083.c476800186@nixpkgs.nixlore.dev>
In-Reply-To: <55083@nixpkgs.nixlore.dev>
References: <55083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55083#issuecomment-476800186
X-GitHub-Login: louis-frayser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**nixos-version** 
18.09.2391.918bc442802 (Jellyfish)

### Comment
I tried nixos-rebuild  and also nix-env  to install  the aforementioned packages
   but  User Manager does not show up in the Plasma5 _System Settings/Account Details_

**nix-env -q**
accountsservice-0.6.50
user-manager-5.13.4

**nix-channel --list**
nixos https://nixos.org/channels/nixos-18.09

[some-conf.zip](https://github.com/NixOS/nixpkgs/files/3009811/some-conf.zip)
