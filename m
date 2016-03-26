From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crashplan: 3.6.4 -> 4.6.0
Date: Sat, 26 Mar 2016 00:39:23 +0000
Message-ID: <14066.c201618685@nixpkgs.nixlore.dev>
In-Reply-To: <14066@nixpkgs.nixlore.dev>
References: <14066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14066#issuecomment-201618685
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure.  Even weirder, I have two local copies of the tarball in my `/nix/store/`, and neither one has either of those hashes:

```
$ sha256sum /nix/store/*-CrashPlan_4.6.0_Linux.tgz
8730b5333549c18329a8b3898b679d9ce0134d279b50c4020874b71ba2993f41  /nix/store/kljk3yhfaax0b8acvqb8c97bvy900lrh-CrashPlan_4.6.0_Linux.tgz
8730b5333549c18329a8b3898b679d9ce0134d279b50c4020874b71ba2993f41  /nix/store/sr0rwfxhlyj9mfsxvsjyffnjqaxrzpsw-CrashPlan_4.6.0_Linux.tgz
```
