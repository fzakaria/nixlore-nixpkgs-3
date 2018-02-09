From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typora: 0.9.41 -> 0.9.44
Date: Fri, 09 Feb 2018 09:32:37 +0000
Message-ID: <34673.c364382351@nixpkgs.nixlore.dev>
In-Reply-To: <34673@nixpkgs.nixlore.dev>
References: <34673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34673#issuecomment-364382351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, unfree... nevertheless I get a 404 when downloading the deb package:

```console
$ nix-shell --keep-going -j4 --option build-use-sandbox true -p typora
these derivations will be built:
  /nix/store/5lc9mll438vrc385qg7jqnj9r47q1ph9-typora_0.9.43_amd64.deb.drv
  /nix/store/y7ajy1kw9fmmzjl12cv13jlfw74ig7g3-typora-0.9.43.drv
building '/nix/store/5lc9mll438vrc385qg7jqnj9r47q1ph9-typora_0.9.43_amd64.deb.drv'...
trying https://www.typora.io/linux/typora_0.9.43_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download typora_0.9.43_amd64.deb from any mirror
builder for '/nix/store/5lc9mll438vrc385qg7jqnj9r47q1ph9-typora_0.9.43_amd64.deb.drv' failed with exit code 1
cannot build derivation '/nix/store/y7ajy1kw9fmmzjl12cv13jlfw74ig7g3-typora-0.9.43.drv': 1 dependencies couldn't be built
error: build of '/nix/store/y7ajy1kw9fmmzjl12cv13jlfw74ig7g3-typora-0.9.43.drv' failed
```
