From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make fail2ban work again
Date: Sun, 13 Dec 2015 17:40:03 +0000
Message-ID: <11683.c164279574@nixpkgs.nixlore.dev>
In-Reply-To: <11683@nixpkgs.nixlore.dev>
References: <11683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11683#issuecomment-164279574
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl the Travis build fails with: 

```
error: [Errno 2] No such file or directory: '/usr/include/systemd/sd-messages.h'
```

Do you have chroot building enabled for nix? That might help to reproduce it.
