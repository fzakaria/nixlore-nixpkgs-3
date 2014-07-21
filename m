From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On `environment.systemVariables`
Date: Mon, 21 Jul 2014 03:02:44 +0000
Message-ID: <2953.c49568852@nixpkgs.nixlore.dev>
In-Reply-To: <2953@nixpkgs.nixlore.dev>
References: <2953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2953#issuecomment-49568852
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the status of this problem? The `sudo nix-channel --update` with an HTTPS url still doesn't work?

Also the docs http://nixos.org/nixos/manual/#sec-upgrading and current ISOs still use HTTPS url, but then show adding an HTTP based URL. And furthermore the HTTPS url redirects to HTTP? 

```
$ nix-channel --list | grep nixos
nixos https://nixos.org/channels/nixos-unstable
$ nix-channel --add http://nixos.org/channels/channel-name nixos
```
