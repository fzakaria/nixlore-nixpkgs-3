From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 15:09:22 +0000
Message-ID: <36377.c370812113@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370812113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=ae897b69-bce9-4d2b-a8a2-fef25c160158)

Partial log (click to expand)
```
fetching path ‘/nix/store/31na692wpb6xymrni31xjzchdsw1pw23-telegram-desktop-1.2.6’...

*** Downloading ‘https://cache.nixos.org/nar/1mmwmcmksrnam0r9xdr5nn4va9ixdk2g74w81g709f28x77gz897.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/31na692wpb6xymrni31xjzchdsw1pw23-telegram-desktop-1.2.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 64 17.6M   64 11.3M    0     0  8740k      0  0:00:02  0:00:01  0:00:01 8734k
100 17.6M  100 17.6M    0     0  9893k      0  0:00:01  0:00:01 --:--:-- 9887k

/nix/store/mi635lx8895xmbyj68fdvs3n4prfvxmn-SDL-1.2.15
/nix/store/v6lgmjrwald2a45aapy701rf8r86vmq8-SDL2-2.0.7
/nix/store/31na692wpb6xymrni31xjzchdsw1pw23-telegram-desktop-1.2.6
```
