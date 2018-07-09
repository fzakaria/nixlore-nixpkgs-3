From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
Date: Mon, 09 Jul 2018 21:57:15 +0000
Message-ID: <41651.c403633415@nixpkgs.nixlore.dev>
In-Reply-To: <41651@nixpkgs.nixlore.dev>
References: <41651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41651#issuecomment-403633415
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Yes I am.
I just tried updating a pkg in my local nixpkgs, and got it again when I ran ``nixos-rebuild``.

Also, as a user,I tried:
```
nix-env -f $NIXPKGS -i clipster
installing 'clipster-2.0.0'
these derivations will be built:
  /nix/store/rcdg9dab82vc1vqzk4qhvr5lx91jwi7x-source.drv
  /nix/store/4n3m6615w9cq9n5dz61ah2fb4l04gjad-clipster-2.0.0.drv
error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
```
