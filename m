From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: init at 2018-05-12
Date: Thu, 12 Jul 2018 20:41:00 +0000
Message-ID: <43432.c404643668@nixpkgs.nixlore.dev>
In-Reply-To: <43432@nixpkgs.nixlore.dev>
References: <43432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43432#issuecomment-404643668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43432&attempt_id=0fb6a82a-b6b4-47a1-8587-21d1d4fc4ff6)

Attempted: circleci-cli

Partial log (click to expand)
```

fetching path ‘/nix/store/2lqrk9d8hywh7jwxfsm7cl6rxzzyl5lp-docker-18.03.1-ce’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/03ib3anvcb2f1kynjr7hwik80852bn1lnc8fs4bx35gji5wfjy7h.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/2lqrk9d8hywh7jwxfsm7cl6rxzzyl5lp-docker-18.03.1-ce’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 11 20.7M   11 2378k    0     0  2378k      0  0:00:08 --:--:--  0:00:08 7433k
 53 20.7M   53 11.1M    0     0  11.1M      0  0:00:01  0:00:01 --:--:-- 8614k
 97 20.7M   97 20.1M    0     0  10.0M      0  0:00:02  0:00:02 --:--:-- 8898k
100 20.7M  100 20.7M    0     0  10.3M      0  0:00:02  0:00:02 --:--:-- 8924k

cannot build derivation ‘/nix/store/sfrs6k9dmxk310nf0ssw7r0q625fs407-circleci-cli-2018-05-12.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/sfrs6k9dmxk310nf0ssw7r0q625fs407-circleci-cli-2018-05-12.drv’ failed
```
