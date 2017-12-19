From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 0.29.0 -> 0.30.0
Date: Tue, 19 Dec 2017 18:40:29 +0000
Message-ID: <32841.c352848560@nixpkgs.nixlore.dev>
In-Reply-To: <32841@nixpkgs.nixlore.dev>
References: <32841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32841#issuecomment-352848560
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `error: cannot download gparted-0.30.0.tar.gz from any mirror`

For me the download is completed successfully:
```
$ grep -A 9 'building.*gparted-0.30.0.tar.gz' /var/tmp/nix-build.log
building path(s) ‘/nix/store/advzw0lvckil141v68q2nkk49q80gvkj-gparted-0.30.0.tar.gz’

trying http://downloads.sourceforge.net/gparted/gparted-0.30.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   398    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0   367    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 3695k  100 3695k    0     0  1847k      0  0:00:02  0:00:02 --:--:-- 3499k
building path(s) ‘/nix/store/5jd3n1kmi9szyhvg3x0jbypcznb28laj-gparted-0.30.0’
unpacking sources
```

Can it be the case that the download issue is local to the test machine?
