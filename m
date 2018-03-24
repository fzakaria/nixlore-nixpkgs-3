From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fix incorrect sha256
Date: Sat, 24 Mar 2018 12:43:45 +0000
Message-ID: <37728.c375886287@nixpkgs.nixlore.dev>
In-Reply-To: <37728@nixpkgs.nixlore.dev>
References: <37728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37728#issuecomment-375886287
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea. It looks like it has changed. Here are digests that they list: https://download.kde.org/stable/krita/4.0.0/krita-4.0.0.tar.gz.mirrorlist

```
$ curl -LO https://download.kde.org/stable/krita/4.0.0/krita-4.0.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   334  100   334    0     0    337      0 --:--:-- --:--:-- --:--:--   337
100  226M  100  226M    0     0  16.2M      0  0:00:13  0:00:13 --:--:-- 20.0M
$ sha256sum krita-4.0.0.tar.gz 
5ff1925361c65e5a8ca6949035ef3d1291488b63f0f473dbf62bf70a525d0336  krita-4.0.0.tar.gz
```

I'll ask on `#krita`.
