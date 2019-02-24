From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Sun, 24 Feb 2019 20:35:46 +0000
Message-ID: <55945.c466814366@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-466814366
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I can still reproduce this on my MacBook with
```console
# nixos-rebuild boot -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/9bd45dddf81.tar.gz
```

It is strangely consistent for just some kind of a race condition...
