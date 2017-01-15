From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no package for powerDNS
Date: Sun, 15 Jan 2017 15:35:55 +0000
Message-ID: <18703.c272702625@nixpkgs.nixlore.dev>
In-Reply-To: <18703@nixpkgs.nixlore.dev>
References: <18703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18703#issuecomment-272702625
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's really easy to switch to the unstable channel. just do 

```
nix-channel --remove nixos && nix-channel --add https://nixos.org/channels/nixos-unstable nixos && nix-channel --update
```
