From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update Geary to 0.12.2 from master
Date: Mon, 21 May 2018 20:41:31 +0000
Message-ID: <40845.c390776019@nixpkgs.nixlore.dev>
In-Reply-To: <40845@nixpkgs.nixlore.dev>
References: <40845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40845#issuecomment-390776019
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but if i do
```
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
```
i will not be able to update all the manually installed "stable" packages to "stable" versions with
```
nix-env -u '*'
```
Will there be a way to update all installed packages from stable to the newer versions from stable?
