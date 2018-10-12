From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.1 -> 1.5.2
Date: Fri, 12 Oct 2018 01:32:55 +0000
Message-ID: <48128.c429174518@nixpkgs.nixlore.dev>
In-Reply-To: <48128@nixpkgs.nixlore.dev>
References: <48128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48128#issuecomment-429174518
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't appear to have obvious case collisions on this macOS, so I'm not sure why it fails.

Furthermore, I'm on macOS, and:

```
$ nix-prefetch-url --unpack https://github.com/go-gitea/gitea/archive/v1.5.2.tar.gz
unpacking...
path is '/nix/store/n3bg2vhxv8yfc631la9gfykglg3f55b3-v1.5.2.tar.gz'
049f4gs1lw14l0ybz6rx6sibwpqdihqrx1qgvs6ghy6asrc2blif
```

I'm not running a case-sensitive filesystem so I'm puzzled.
