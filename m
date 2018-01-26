From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bombono gcc7
Date: Fri, 26 Jan 2018 23:14:45 +0000
Message-ID: <34293.r91996227@nixpkgs.nixlore.dev>
In-Reply-To: <34293@nixpkgs.nixlore.dev>
References: <34293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34293#pullrequestreview-91996227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```


trying https://aur.archlinux.org/cgit/aur.git/plain/fix_throw_specifications.patch?h=e6cc6bc80c672aaa1a2260abfe8823da299a192c
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 13332  100 13332    0     0  13332      0  0:00:01 --:--:--  0:00:01 28794

100   383  100   383    0     0    383      0  0:00:01 --:--:--  0:00:01  1204

100  1027  100  1027    0     0   1027      0  0:00:01 --:--:--  0:00:01  3229
cannot build derivation ‘/nix/store/m05h9f9qfkk00fldqv6rcp9r3gwx3fv4-bombono-1.2.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/m05h9f9qfkk00fldqv6rcp9r3gwx3fv4-bombono-1.2.4.drv’ failed
```
