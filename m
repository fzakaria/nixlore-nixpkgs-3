From: "vu3rdd" <vu3rdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 14:43:15 +0000
Message-ID: <7611.c97088274@nixpkgs.nixlore.dev>
In-Reply-To: <7611@nixpkgs.nixlore.dev>
References: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611#issuecomment-97088274
X-GitHub-Login: vu3rdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here it is:

```
[ram@nixos:~]$ nix-shell -p hello
these paths will be fetched (0.05 MiB download, 0.21 MiB unpacked):
  /nix/store/jg990hzan73yksf8gghmri5iszdrr8mg-stdenv
  /nix/store/qbjjyf1s5lhc59vir6rj7j1zxzq4i6w4-hello-2.10
fetching path ‘/nix/store/qbjjyf1s5lhc59vir6rj7j1zxzq4i6w4-hello-2.10’...

*** Downloading ‘https://cache.nixos.org/nar/166y7i5irx8sgm1whwjbq32xj8cn86yxbw2qfgwr1ldi915wili6.nar.xz’ to ‘/nix/store/qbjjyf1s5lhc59vir6rj7j1zxzq4i6w4-hello-2.10’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 40308  100 40308    0     0  19735      0  0:00:02  0:00:02 --:--:-- 25608

fetching path ‘/nix/store/jg990hzan73yksf8gghmri5iszdrr8mg-stdenv’...

*** Downloading ‘https://cache.nixos.org/nar/0arra09bx5p4kr5yc2n9vs9m1awkpjwk12idl108zafq7fad4vp9.nar.xz’ to ‘/nix/store/jg990hzan73yksf8gghmri5iszdrr8mg-stdenv’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  7356  100  7356    0     0  10359      0 --:--:-- --:--:-- --:--:-- 10375


[ram@nixos:~]$ 
```
