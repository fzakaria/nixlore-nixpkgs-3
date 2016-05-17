From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt download 404 due to changed path
Date: Tue, 17 May 2016 09:26:22 +0000
Message-ID: <15511.c219665396@nixpkgs.nixlore.dev>
In-Reply-To: <15511@nixpkgs.nixlore.dev>
References: <15511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15511#issuecomment-219665396
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not getting 404. Any idea why?

```
$ sudo nix-build -A libgcrypt.src --check
checking path(s) ‘/nix/store/i7ibifd2wsqfygwvi7f4l3lnyy61xv8m-libgcrypt-1.7.0.tar.bz2’

trying https://gnupg.org/ftp/gcrypt/libgcrypt/libgcrypt-1.7.0.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2773k  100 2773k    0     0  4354k      0 --:--:-- --:--:-- --:--:-- 4424k
/nix/store/i7ibifd2wsqfygwvi7f4l3lnyy61xv8m-libgcrypt-1.7.0.tar.bz2
```
