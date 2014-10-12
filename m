From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core: bump version from 1.0.2 to 1.0.6
Date: Sun, 12 Oct 2014 04:51:33 +0000
Message-ID: <4449.c58773526@nixpkgs.nixlore.dev>
In-Reply-To: <4449@nixpkgs.nixlore.dev>
References: <4449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4449#issuecomment-58773526
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about fetchFromGitHub, but if I use this, size is still 220MB.

```
trying https://github.com/arduino/Arduino/archive/90bd172f3007163c6e2522c931113c291ffa4d8a.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  222M    0  222M    0     0  1246k      0 --:--:--  0:03:02 --:--:-- 1510k
```

Which method is preferred, fetchgit or fetchFromGitHub ? Personally i would prefer fetchgit because rev is more human readable and i don't have to bother with commit hashes. fetchFromGitHub doesnt allow `rev = "refs/tags/${version}";`
