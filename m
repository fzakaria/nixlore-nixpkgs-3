From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Just updated, display-manager crashes on boot
Date: Thu, 17 Jan 2019 13:28:35 +0000
Message-ID: <54088.c455171798@nixpkgs.nixlore.dev>
In-Reply-To: <54088@nixpkgs.nixlore.dev>
References: <54088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54088#issuecomment-455171798
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get my system back by building from the `master` branch:
```
sudo nixos-rebuild switch -I nixpkgs=/home/olivier/nix/nixpkgs
```

I didn't have to change the configuration file.

I keep looking for the root cause.
