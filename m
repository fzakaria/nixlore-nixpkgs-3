From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Sat, 06 Aug 2016 00:37:20 +0000
Message-ID: <16391.c237995331@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-237995331
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided to give it a try. I do:

```
nix-env -i texlive-combined-full-2016 -f .
```

and eventually get

```
building path(s) ‘/nix/store/qzf71chdi51pswanqgrmam5qmlsiszqq-texlive-2up-2016’
building path(s) ‘/nix/store/hmckry7gfm1lp72w6p28vldw3lpxppsm-texlive-20160523-source.tar.xz’

trying ftp://tug.org/historic/systems/texlive/2016/texlive-20160523-source.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (78) RETR response: 550
error: cannot download texlive-20160523-source.tar.xz from any mirror
```
