From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psmisc: 23.1 -> 23.2
Date: Wed, 26 Sep 2018 13:49:30 +0000
Message-ID: <46977.c424722296@nixpkgs.nixlore.dev>
In-Reply-To: <46977@nixpkgs.nixlore.dev>
References: <46977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46977#issuecomment-424722296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46977&attempt_id=a2815628-e447-401c-a5b2-894d89aeff8c)

Attempted: psmisc

Partial log (click to expand)
```

trying https://gitlab.com/api/v4/projects/%2Fpsmisc%2Fpsmisc/repository/archive.tar.gz?sha=v23.2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/j3rmwlbsnaax9yixxb9idvccx5x01pv0-source.drv' failed with exit code 1
cannot build derivation '/nix/store/jxf9kmvbdkvkfm5as445darv7isfa9bh-psmisc-23.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jxf9kmvbdkvkfm5as445darv7isfa9bh-psmisc-23.2.drv' failed
```
