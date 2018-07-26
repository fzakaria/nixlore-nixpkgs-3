From: "rossabaker" <rossabaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: 0.4.1 -> 0.5.1
Date: Thu, 26 Jul 2018 04:16:32 +0000
Message-ID: <43981.c407971326@nixpkgs.nixlore.dev>
In-Reply-To: <43981@nixpkgs.nixlore.dev>
References: <43981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43981#issuecomment-407971326
X-GitHub-Login: rossabaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already an 0.5.1.  Hashes:

```bash
$ for i in linux_386 linux_amd64 darwin_amd64; do nix-prefetch-url --unpack https://cache.agilebits.com/dist/1P/op/pkg/v0.5.1/op_${i}_v0.5.1.zip; done
unpacking...
path is '/nix/store/3hiwj9wby836rhdsqqn69946zbc076a2-op_linux_386_v0.5.1.zip'
08kzjilxpkvlwqjyxnic1n6xiy6gkndijwxdksm59k7c56mdawsz
unpacking...
path is '/nix/store/g6lvv12rzfk47qys7fd5ghn3lkym272p-op_linux_amd64_v0.5.1.zip'
1bsbzaqws0z991r6rkjrxay74fj4g5ld4d748ygr0950zwi1m3h7
unpacking...
path is '/nix/store/f6v0rbmxl2j2v4z2sjd59fbz324y38x2-op_darwin_amd64_v0.5.1.zip'
1dhr8m9icip27v802gxl1vhl9rf0jq5awirdm72lqmlypj86df0g
```
