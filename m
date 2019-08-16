From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18.2.9 -> 19.1.1
Date: Fri, 16 Aug 2019 17:02:25 +0000
Message-ID: <66692.c522080355@nixpkgs.nixlore.dev>
In-Reply-To: <66692@nixpkgs.nixlore.dev>
References: <66692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66692#issuecomment-522080355
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't it be that the expected sha256 is simply incorrect? I obtain the exact same sha as @mmahut:

```bash
$ nix-prefetch-url https://www.syntevo.com/downloads/smartgit/smartgit-linux-19_1_1.tar.gz
[47.7 MiB DL]
path is '/nix/store/ifbgm8klj9lzccg59n5pym0dicki5xzn-smartgit-linux-19_1_1.tar.gz'
0i0dvyy9d63f4hk8czlyk83ai0ywhqp7wbdkq3s87l7irwgs42jy
```
