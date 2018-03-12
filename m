From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3: 6.0-2016.11.16-unstable -> 7.0
Date: Mon, 12 Mar 2018 21:52:25 +0000
Message-ID: <36821.c372475230@nixpkgs.nixlore.dev>
In-Reply-To: <36821@nixpkgs.nixlore.dev>
References: <36821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36821#issuecomment-372475230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36821&attempt_id=19e595a7-195b-4197-835e-d8ba0c47d00f)

Attempted: f3

Partial log (click to expand)
```

trying https://github.com/AltraMayor/f3-7.0/archive/v7.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/g21kwpd35ry3ii94dyp9xk92a0nz72qa-source.drv' failed with exit code 1
cannot build derivation '/nix/store/jhmgfrc9i4dg5gralgikkqz1ijcz1kzv-f3-7.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jhmgfrc9i4dg5gralgikkqz1ijcz1kzv-f3-7.0.drv' failed
```
