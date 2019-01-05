From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flatpak: Marker (markdown editor) does not start up
Date: Sat, 05 Jan 2019 17:40:27 +0000
Message-ID: <53441.c451675026@nixpkgs.nixlore.dev>
In-Reply-To: <53441@nixpkgs.nixlore.dev>
References: <53441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53441#issuecomment-451675026
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have
```console
$ flatpak --version
Flatpak 1.0.5
```

It is installed by setting `services.flatpak.enable = true;` in `/etc/nixos/configuration.nix`, so i suppose it is from `nixos-18.09` channel.
