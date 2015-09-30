From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: version string broken
Date: Wed, 30 Sep 2015 19:06:09 +0000
Message-ID: <9968.c144508983@nixpkgs.nixlore.dev>
In-Reply-To: <9968@nixpkgs.nixlore.dev>
References: <9968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9968#issuecomment-144508983
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -qa | grep syncthing
go1.4-syncthing-v0.11.24
go1.4-syncthing-v0.11.24
go1.4-syncthing-v0.11.24
go1.4-syncthing-v0.11.25
go1.4-syncthing-v0.11.25
go1.4-syncthing-v0.11.25
go1.5-syncthing-v0.11.24
go1.5-syncthing-v0.11.24
go1.5-syncthing-v0.11.25
go1.5-syncthing-v0.11.25
pypy2.6-syncthing-gtk-0.6.3
pypy2.6-syncthing-gtk-0.6.3
python2.7-syncthing-gtk-0.6.3
python2.7-syncthing-gtk-0.6.3
```

i don't know why this happens.

```
$ nix-env -i go1.4-syncthing-v0.11.25
warning: there are multiple derivations named ‘go1.4-syncthing-v0.11.25’; using the first one
installing ‘go1.4-syncthing-v0.11.25’
```

but i now can confirm that this problem is solved. :+1:
