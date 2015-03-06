From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: happy-1.19.5 test suite fails for me on Fedora 21
Date: Fri, 06 Mar 2015 18:08:30 +0000
Message-ID: <6687.c77606183@nixpkgs.nixlore.dev>
In-Reply-To: <6687@nixpkgs.nixlore.dev>
References: <6687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6687#issuecomment-77606183
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: The system’s `/etc/nix/nix.conf` is as follows:

```
build-users-group = nixbld
build-use-chroot = true
auto-optimise-store = true
```
