From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmigemo: init at 1.3e
Date: Sat, 01 Aug 2020 06:23:04 +0000
Message-ID: <81132.c667481369@nixpkgs.nixlore.dev>
In-Reply-To: <81132@nixpkgs.nixlore.dev>
References: <81132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81132#issuecomment-667481369
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `installPhase`, `install` command fails only in sandbox. Why...

```
/usr/bin/install -c -m 644 dict/migemo-dict /nix/store/pf570qgjzhswcja6nvp040bav41bxmmg-cmigemo-1.3e/share/migemo/cp932
/nix/store/lpqq5knklpr4v7s7nf2lzx6jx6615q6y-bash-4.4-p23/bin/bash: /usr/bin/install: Operation not permitted
```
