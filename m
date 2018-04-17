From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtkit: fix build
Date: Tue, 17 Apr 2018 14:19:21 +0000
Message-ID: <38847.c382009712@nixpkgs.nixlore.dev>
In-Reply-To: <38847@nixpkgs.nixlore.dev>
References: <38847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38847#issuecomment-382009712
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cypher1 Are you by chance on the `nixos-unstable` channel (look at `sudo nix-channel --list`)?  The `nixos-unstable` got updated today for the first time in two weeks, and so didn't have the update until now.  Check http://howoldis.herokuapp.com/ for the current channel status.

See the [manual](https://nixos.org/nixos/manual/#sec-upgrading) for upgrade instructions.  I usually do the following:
```
sudo nix-channel --update
sudo nixos-rebuild switch
```
