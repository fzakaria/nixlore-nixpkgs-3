From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dlang update
Date: Sat, 03 Mar 2018 21:14:26 +0000
Message-ID: <36258.c370180352@nixpkgs.nixlore.dev>
In-Reply-To: <36258@nixpkgs.nixlore.dev>
References: <36258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36258#issuecomment-370180352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36258&attempt_id=3c5f93d2-3b44-4c2a-8825-a15c305e9ad3)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/863d2yjij6q2vg9s2y9bi3p75xpwhm2b-dubUnittests-1.8.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/863d2yjij6q2vg9s2y9bi3p75xpwhm2b-dubUnittests-1.8.0
checking for references to /tmp/nix-build-dubUnittests-1.8.0.drv-0 in /nix/store/863d2yjij6q2vg9s2y9bi3p75xpwhm2b-dubUnittests-1.8.0...
building path(s) ‘/nix/store/sapbppdg7l1d4a1s8c2yavzk2zq3hrra-dub-1.8.0’
installing
/nix/store/sbnbpkab14vx6ci37529bqjqq9as3cj4-dmd-2.079.0
/nix/store/9s2xd62i2c8hj73in7kr5byzvj7lr0px-dtools-2.079.0
/nix/store/sapbppdg7l1d4a1s8c2yavzk2zq3hrra-dub-1.8.0
```
