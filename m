From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: fix missing mtools dependency
Date: Thu, 10 Dec 2015 04:36:09 +0000
Message-ID: <11549.c163485840@nixpkgs.nixlore.dev>
In-Reply-To: <11549@nixpkgs.nixlore.dev>
References: <11549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11549#issuecomment-163485840
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-store -q --tree /nix/store/k4zh2spsaax99y9zjv3smdkwvnr00pbk-syslinux-2015-11-09/ | grep mtools
+---/nix/store/7d5cxpcvkygsfmvrys7sz3ywj8bj6b9r-mtools-4.0.18
|   +---/nix/store/7d5cxpcvkygsfmvrys7sz3ywj8bj6b9r-mtools-4.0.18 [...]
```

Should be all good now.
