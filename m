From: "bugworm" <bugworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 4.10 kernel patch url is borken
Date: Thu, 11 May 2017 13:03:18 +0000
Message-ID: <25702.c300782377@nixpkgs.nixlore.dev>
In-Reply-To: <25702@nixpkgs.nixlore.dev>
References: <25702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25702#issuecomment-300782377
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing on `17.03.1123.4a7a03913d (Gorilla)` with `nvidia` videodriver
```
trying https://git.archlinux.org/svntogit/packages.git/plain/trunk/kernel_4.10.patch?h=packages/nvidia
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 
error: cannot download nvidia from any mirror
builder for ‘/nix/store/b504xk2j9s72d6j4hkxfpq75zc6ma831-nvidia.drv’ failed with exit code 1
```
