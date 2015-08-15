From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create LVM snapthot
Date: Sat, 15 Aug 2015 10:39:26 +0000
Message-ID: <9246.c131334935@nixpkgs.nixlore.dev>
In-Reply-To: <9246@nixpkgs.nixlore.dev>
References: <9246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9246#issuecomment-131334935
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried to load the corresponding kernel module:

```
$ modprobe dm_snapshot
```
