From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-{4,5,6}: patch compiler-rt to enable basic sanitizer and xray support on musl
Date: Thu, 15 Mar 2018 01:31:41 +0000
Message-ID: <37049.c373230406@nixpkgs.nixlore.dev>
In-Reply-To: <37049@nixpkgs.nixlore.dev>
References: <37049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37049#issuecomment-373230406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37049&attempt_id=c95d5dc5-9fee-43df-ba20-d68736875550)

Attempted: llvm_5

Partial log (click to expand)
```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  3 13.8M    3  526k    0     0   526k      0  0:00:26  0:00:01  0:00:25  378k
 20 13.8M   20 2889k    0     0  1444k      0  0:00:09  0:00:02  0:00:07 1216k
 73 13.8M   73 10.2M    0     0  3489k      0  0:00:04  0:00:03  0:00:01 3096k
100 13.8M  100 13.8M    0     0  4732k      0  0:00:03  0:00:03 --:--:-- 3805k

fetching path ‘/nix/store/x9kqnlrrnsb1a5bkdl731fnwvx9xx9jq-llvm-5.0.1’...

*** Downloading ‘https://cache.nixos.org/nar/00z3wyqx85f9dzn322qgzc8dkdc41w64dsi87ndzhlzzn3r7cyyi.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/x9kqnlrrnsb1a5bkdl731fnwvx9xx9jq-llvm-5.0.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 23.0M    0  203k    0     0   203k      0  0:01:55  0:00:01  0:01:54  179k
  7 23.0M    7 1818k    0     0   909k      0  0:00:25  0:00:02  0:00:23  875k
 36 23.0M   36 8500k    0     0  2833k      0  0:00:08  0:00:03  0:00:05 2752k
 85 23.0M   85 19.7M    0     0  5060k      0  0:00:04  0:00:04 --:--:-- 4929k
100 23.0M  100 23.0M    0     0  5892k      0  0:00:04  0:00:04 --:--:-- 5455k

/nix/store/x9kqnlrrnsb1a5bkdl731fnwvx9xx9jq-llvm-5.0.1
```
