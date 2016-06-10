From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augeas: 1.2.0 -> 1.5.0
Date: Fri, 10 Jun 2016 05:32:16 +0000
Message-ID: <16110.c225096916@nixpkgs.nixlore.dev>
In-Reply-To: <16110@nixpkgs.nixlore.dev>
References: <16110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16110#issuecomment-225096916
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a spurious error indeed. I was able to successfully build this locally earlier. 

```
[kranium@silverspark:~/git/github.com/womfoo/nixpkgs]$ nox-review wip
Building in /tmp/nox-review-9z57uz4h: augeas libguestfs
/nix/store/w87bnz4hjncginsiivvyjv53nqpnk9zr-augeas-1.5.0
/nix/store/93m1dl4gfs03bvnclg2w8la6qs3hf8gf-libguestfs-1.29.5
Result in /tmp/nox-review-9z57uz4h
total 4
lrwxrwxrwx 1 kranium users 56 Jun 10 10:21 result -> /nix/store/w87bnz4hjncginsiivvyjv53nqpnk9zr-augeas-1.5.0
lrwxrwxrwx 1 kranium users 61 Jun 10 10:21 result-2 -> /nix/store/93m1dl4gfs03bvnclg2w8la6qs3hf8gf-libguestfs-1.29.5
```
