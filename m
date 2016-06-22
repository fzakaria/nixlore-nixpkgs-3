From: "iketiunn" <iketiunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox appliance doesn't start graphic environment
Date: Wed, 22 Jun 2016 01:35:28 +0000
Message-ID: <16321.c227620047@nixpkgs.nixlore.dev>
In-Reply-To: <16321@nixpkgs.nixlore.dev>
References: <16321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16321#issuecomment-227620047
X-GitHub-Login: iketiunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that, I install nixos as guest os on windows7 virtualbox5.0.22.

When I upgrade to `16.03.931.2f1174b`, X11 is failed.
but rollback to `16.03.902.a24903b`, it's fine again, some package might break.

nix-channel information：

```
~ $ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-16.03
nixpkgs http://nixos.org/channels/nixpkgs-unstable
```
