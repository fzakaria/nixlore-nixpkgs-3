From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Fri, 12 Jan 2018 13:27:46 +0000
Message-ID: <31223.r88475800@nixpkgs.nixlore.dev>
In-Reply-To: <31223@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#pullrequestreview-88475800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  5 61.1M    5 3175k    0     0  3175k      0  0:00:19  0:00:01  0:00:18 1625k
 42 9015k   42 3813k    0     0  3813k      0  0:00:02  0:00:01  0:00:01 2050k
 17 6058k   17 1086k    0     0  1086k      0  0:00:05  0:00:01  0:00:04 1065k
  9  916k    9 86669    0     0  86669      0  0:00:10 --:--:--  0:00:10  133k
 45 37.5M   45 16.9M    0     0  8699k      0  0:00:04  0:00:02  0:00:02 6368k
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 35 6058k   35 2146k    0     0  1073k      0  0:00:05  0:00:02  0:00:03 1063k
  7 61.1M    7 4519k    0     0  2259k      0  0:00:27  0:00:02  0:00:25 1529k
 61 9015k   61 5541k    0     0  2770k      0  0:00:03  0:00:02  0:00:01 1936k
 76  916k   76  703k    0     0   703k      0  0:00:01  0:00:01 --:--:--  439k
 65  916k   65  600k    0     0   600k      0  0:00:01  0:00:01 --:--:--  420k
 68 37.5M   68 25.9M    0     0  8850k      0  0:00:04  0:00:03  0:00:01 6998k
100  916k  100  916k    0     0   916k      0  0:00:01  0:00:01 --:--:--  479k

building path(s) ‘/nix/store/xv9xbqmlzxb0b3aai73m13iy0v36r8yg-append-initrd-secrets’
killing process 4537
killing process 4533
killing process 4565
killing process 4588
killing process 4481
error: a ‘aarch64-linux’ is required to build ‘/nix/store/k6q6y9vqnhvzz1ypvw9zb8pnkza2zp7g-append-initrd-secrets.drv’, but I am a ‘x86_64-linux’
```
