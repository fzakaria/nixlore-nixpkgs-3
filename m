From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: give melpa and melpa-stable own scope
Date: Mon, 05 Mar 2018 15:38:34 +0000
Message-ID: <36345.c370459260@nixpkgs.nixlore.dev>
In-Reply-To: <36345@nixpkgs.nixlore.dev>
References: <36345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36345#issuecomment-370459260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36345&attempt_id=43350b06-0b81-4fa7-8a4b-0ee20e6d331c)

Partial log (click to expand)
```

 93 5892k   93 5515k    0     0  6496k      0 --:--:-- --:--:-- --:--:-- 6488k
100 5892k  100 5892k    0     0  6658k      0 --:--:-- --:--:-- --:--:-- 6651k

fetching path ‘/nix/store/0g23bp3hp8pskaki9h525fnn24s956h7-emacs-25.3’...

*** Downloading ‘https://cache.nixos.org/nar/1gvaip2hk179204h2g3p8357h25z17syf1wjdmyky21fbp4m1l7q.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/0g23bp3hp8pskaki9h525fnn24s956h7-emacs-25.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 40.1M    0  122k    0     0   176k      0  0:03:53 --:--:--  0:03:53  176k
 30 40.1M   30 12.3M    0     0  7538k      0  0:00:05  0:00:01  0:00:04 7534k
 66 40.1M   66 26.6M    0     0   9.7M      0  0:00:04  0:00:02  0:00:02 9998k
 98 40.1M   98 39.3M    0     0  10.8M      0  0:00:03  0:00:03 --:--:-- 10.8M
100 40.1M  100 40.1M    0     0  10.8M      0  0:00:03  0:00:03 --:--:-- 10.8M

/nix/store/0g23bp3hp8pskaki9h525fnn24s956h7-emacs-25.3
```
