From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Wed, 07 Nov 2018 14:20:39 +0000
Message-ID: <49220.c436637984@nixpkgs.nixlore.dev>
In-Reply-To: <49220@nixpkgs.nixlore.dev>
References: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220#issuecomment-436637984
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does double the closure size of vagrant. Not sure if that's a problem.
```
# before
/nix/store/2kv4z9c3d7p8k3ssvx85wsspfslfhvrd-vagrant-2.1.2         250885416
# after
/nix/store/832z67mz9z1sq6zxh0zym2xyz44s7g7p-vagrant-2.2.0         551210856
```
