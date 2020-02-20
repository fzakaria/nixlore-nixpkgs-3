From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dum: cleaning
Date: Thu, 20 Feb 2020 06:56:25 +0000
Message-ID: <80606.r361667789@nixpkgs.nixlore.dev>
In-Reply-To: <80606@nixpkgs.nixlore.dev>
References: <80606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80606#pullrequestreview-361667789
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/lg331ix7bmr48fc5fl8jyv40fxw8vjpv-source.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/mjambon/ocaml4.07.1-dum-1.0.1/archive/v1.0.1.tar.gz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download source from any mirror
cannot build derivation '/nix/store/hgnlg5fspya992ljs0qjqv4136kx0asa-ocaml4.07.1-dum-1.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j66y3lsxilxqc1l0f3r6flx4kv2l7l2w-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 4 copied (279.9 MiB), 60.0 MiB DL]
error: build of '/nix/store/j66y3lsxilxqc1l0f3r6flx4kv2l7l2w-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80606
1 package failed to build:
ocamlPackages.dum
```
