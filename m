From: "grantwwu" <grantwwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.6-deluge-1.3.13 does not install
Date: Sun, 30 Jul 2017 00:50:40 +0000
Message-ID: <27757.c318869606@nixpkgs.nixlore.dev>
In-Reply-To: <27757@nixpkgs.nixlore.dev>
References: <27757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27757#issuecomment-318869606
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case this is useful

```
grantwu@allegheny:~ ⇒ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
grantwu@allegheny:~ ⇒ nix-env -qa '.*deluge.*' | cat
python2.7-deluge-1.3.13
python2.7-deluge-1.3.13
python3.6-deluge-1.3.13
```
