From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20181201_a -> 20190101_a
Date: Tue, 08 Jan 2019 20:09:54 +0000
Message-ID: <53577.c452434860@nixpkgs.nixlore.dev>
In-Reply-To: <53577@nixpkgs.nixlore.dev>
References: <53577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53577#issuecomment-452434860
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the tarball was removed:
```
  trying http://www.iram.fr/~gildas/dist/archive/gildas/gildas-src-jan19a.tar.gz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download gildas-src-jan19a.tar.gz from any mirror
```
I can't see it on http://www.iram.fr/~gildas/dist/archive/gildas/ or http://www.iram.fr/~gildas/dist/
