From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: Update SHA256
Date: Sun, 28 Apr 2019 17:22:21 +0000
Message-ID: <60316.c487399038@nixpkgs.nixlore.dev>
In-Reply-To: <60316@nixpkgs.nixlore.dev>
References: <60316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60316#issuecomment-487399038
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. `x86_64-linux` also changed, would you mind also updating it?
```
$ for i in linux_386 linux_amd64 darwin_amd64; do nix-prefetch-url --unpack https://cache.agilebits.com/dist/1P/op/pkg/v0.5.5/op_${i}_v0.5.5.zip; done
unpacking...
[2.3 MiB DL]
path is '/nix/store/rrkbll058zxzi4i4q4gcjkl03fmmz06p-op_linux_386_v0.5.5.zip'
1jwkvj6xxfgn08j6wzwcra3p1dp04vblzr2g5s1y3bj4r7gs4gax
unpacking...
[2.4 MiB DL]
path is '/nix/store/zmffa8hjk1qpa96dz32yspk2pqglk9wb-op_linux_amd64_v0.5.5.zip'
1svic2b2msbwzfx3qxfglxp0jjzy3p3v78273wab942zh822ld8b
unpacking...
[3.5 MiB DL]
path is '/nix/store/dwr2k3prgsy0qkxclb3z34knqcp4a1r6-op_darwin_amd64_v0.5.5.zip'
03bnwn06066hvp0n30260mhvkjr60dl93nj9l7p6a0ndcv7w77r8
```
