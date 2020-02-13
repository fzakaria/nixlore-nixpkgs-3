From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.docker-preloader: Port to Python
Date: Thu, 13 Feb 2020 23:28:24 +0000
Message-ID: <80051.c586022658@nixpkgs.nixlore.dev>
In-Reply-To: <80051@nixpkgs.nixlore.dev>
References: <80051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80051#issuecomment-586022658
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc Did this succeed on your machine? Seems to fail on ofborg:

```
open /var/lib/docker/overlay2/e15685a6d503df5e91f284dccf1fe62a2fddbe3db41c4386b883edad8ff1eb13/committed: read-only file system"
```
