From: "dR3b" <dR3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Mon, 08 Jul 2019 15:12:27 +0000
Message-ID: <50455.c509267160@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-509267160
X-GitHub-Login: dR3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



```
programs.ssh.startAgent = true;
```
I don't have Xorg running. It's still broken!
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.03.173068.9ec7625cee5 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(sysadmin): `""`
 - channels(root): `"nixos-19.03.173068.9ec7625cee5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
