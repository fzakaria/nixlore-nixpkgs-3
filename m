From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorboard failing to start in unstable
Date: Wed, 20 Nov 2019 23:30:24 +0000
Message-ID: <73840.c556548326@nixpkgs.nixlore.dev>
In-Reply-To: <73840@nixpkgs.nixlore.dev>
References: <73840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73840#issuecomment-556548326
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can get maintainer information by doing the following:

```
$ nix eval nixpkgs.python3Packages.tensorflow-tensorboard.meta.maintainers
[ { email = "ab@fmap.me"; github = "abbradar"; name = "Nikolay Amiantov"; } ]
```
