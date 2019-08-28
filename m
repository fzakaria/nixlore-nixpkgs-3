From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitlab results in 404 for at least shrinkpath.el when trying to build doom-modeline
Date: Wed, 28 Aug 2019 09:42:33 +0000
Message-ID: <67434.c525667288@nixpkgs.nixlore.dev>
In-Reply-To: <67434@nixpkgs.nixlore.dev>
References: <67434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67434#issuecomment-525667288
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It exists here: https://releases.nixos.org/nixos/19.03/nixos-19.03.173135.58b68770692

Pinned like this:
```nix
  system = {
    # to update:
    # sudo nix-channel --update
    # sudo nix-channel --list
    # click nixos link, and in title copy over the hash
    nixos.version = "19.03.173135.58b68770692";

    # to upgrade, add a channel:
    # $ sudo nix-channel --add https://nixos.org/channels/nixos-18.09 nixos
    # $ sudo nixos-rebuild switch --upgrade
    stateVersion = "19.03"; # Did you read the comment?
  };
```
