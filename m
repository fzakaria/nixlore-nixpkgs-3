From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rWrapper depends on MASS_7.3-44.tar.gz that cannot be downloaded
Date: Wed, 25 Nov 2015 16:18:45 +0000
Message-ID: <11264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11264
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to `nix-env -i nixpkgs.rWrapper` (in order to do [this](https://nixos.org/wiki/R) afterwards), I get a lot of

```
trying http://brieger.esalq.usp.br/CRAN/src/contrib/MASS_7.3-44.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (22) The requested URL returned error: 404 Not Found
```

It tries to find it on various servers but always receives a 404 error.
(I'm using Ubuntu 15.10)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11264
