From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Refactor to generic builder
Date: Fri, 23 Feb 2018 06:41:42 +0000
Message-ID: <35381.c367924257@nixpkgs.nixlore.dev>
In-Reply-To: <35381@nixpkgs.nixlore.dev>
References: <35381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35381#issuecomment-367924257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35381&attempt_id=c9cef512-230e-400c-93e1-f5403ee0cf29)

Partial log (click to expand)
```
these paths will be fetched (118.55 MiB download, 663.73 MiB unpacked):
  /nix/store/r7p21cmhq0jimq2f8c8y5sm2vqg2ap99-go-1.10
fetching path ‘/nix/store/r7p21cmhq0jimq2f8c8y5sm2vqg2ap99-go-1.10’...

*** Downloading ‘https://cache.nixos.org/nar/0vvv568kyrg93mn86lp8rilinmyg44l5m9bwfw3g6rmi63lfvgaw.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/r7p21cmhq0jimq2f8c8y5sm2vqg2ap99-go-1.10’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  3  118M    3 4456k    0     0  6062k      0  0:00:20 --:--:--  0:00:20 6054k
 13  118M   13 16.4M    0     0  9747k      0  0:00:12  0:00:01  0:00:11 9741k
 23  118M   23 27.8M    0     0  10.2M      0  0:00:11  0:00:02  0:00:09 10.2M
 33  118M   33 39.2M    0     0  10.4M      0  0:00:11  0:00:03  0:00:08 10.4M
 42  118M   42 50.5M    0     0  10.6M      0  0:00:11  0:00:04  0:00:07 10.6M
 52  118M   52 61.9M    0     0  10.8M      0  0:00:10  0:00:05  0:00:05 11.5M
 61  118M   61 73.3M    0     0  10.9M      0  0:00:10  0:00:06  0:00:04 11.3M
 71  118M   71 84.6M    0     0  10.9M      0  0:00:10  0:00:07  0:00:03 11.3M
 81  118M   81 96.0M    0     0  10.9M      0  0:00:10  0:00:08  0:00:02 11.3M
 90  118M   90  107M    0     0  11.0M      0  0:00:10  0:00:09  0:00:01 11.3M
100  118M  100  118M    0     0  11.0M      0  0:00:10  0:00:10 --:--:-- 11.2M
100  118M  100  118M    0     0  11.0M      0  0:00:10  0:00:10 --:--:-- 11.2M

/nix/store/r7p21cmhq0jimq2f8c8y5sm2vqg2ap99-go-1.10
```
