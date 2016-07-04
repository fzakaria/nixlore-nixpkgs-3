From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmuxinator and bundler fail
Date: Mon, 04 Jul 2016 07:42:24 +0000
Message-ID: <16648.c230225812@nixpkgs.nixlore.dev>
In-Reply-To: <16648@nixpkgs.nixlore.dev>
References: <16648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16648#issuecomment-230225812
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have been fixed with the last update of tmuxinator (#15870) on the unstable channel.

Could you try it with the following command and check if it works?

```
$ nix-shell -p tmuxinator -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz --pure
```
