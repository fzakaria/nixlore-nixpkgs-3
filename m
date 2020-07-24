From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Fri, 24 Jul 2020 19:23:15 +0000
Message-ID: <64922.c663695030@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-663695030
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run in the issue at the end of `nixos-rebuild switch`. Putting `system.stateVersion = "20.03";` into `/etc/nixos/configuration.nix` doesn't help.

```
nixos-version 
20.03.2648.69af91469be (Markhor)
```
