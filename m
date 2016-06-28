From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amarok is unusable
Date: Tue, 28 Jun 2016 02:59:28 +0000
Message-ID: <15264.c228935425@nixpkgs.nixlore.dev>
In-Reply-To: <15264@nixpkgs.nixlore.dev>
References: <15264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15264#issuecomment-228935425
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running it like this makes it work:

```
MY_BASEDIR_VERSION=/nix/store/8dlai5mmg5vrqlpnjkjdcjvw6hmb29mj-mariadb-10.1.9 amarok
```
