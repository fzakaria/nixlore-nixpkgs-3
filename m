From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: use prefix instead of DESTDIR
Date: Tue, 10 Apr 2018 13:51:27 +0000
Message-ID: <38682.c380105613@nixpkgs.nixlore.dev>
In-Reply-To: <38682@nixpkgs.nixlore.dev>
References: <38682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38682#issuecomment-380105613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38682&attempt_id=0075771c-0d0b-4a04-bd01-d962a6d9237d)

Attempted: linuxPackages.perf

Partial log (click to expand)
```
/nix/store/xgh6zvb9jav6hrqcsp8ck1la66y8w56w-perf-linux-4.14.33/libexec/perf-core/scripts/perl/rw-by-file.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl -w"
/nix/store/xgh6zvb9jav6hrqcsp8ck1la66y8w56w-perf-linux-4.14.33/libexec/perf-core/perf-with-kcore: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/xgh6zvb9jav6hrqcsp8ck1la66y8w56w-perf-linux-4.14.33/libexec/perf-core/perf-archive: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/xgh6zvb9jav6hrqcsp8ck1la66y8w56w-perf-linux-4.14.33/libexec/perf-core/tests/attr.py: interpreter directive changed from " /usr/bin/python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
checking for references to /build in /nix/store/xgh6zvb9jav6hrqcsp8ck1la66y8w56w-perf-linux-4.14.33...
moving /nix/store/xgh6zvb9jav6hrqcsp8ck1la66y8w56w-perf-linux-4.14.33/lib64/* to /nix/store/xgh6zvb9jav6hrqcsp8ck1la66y8w56w-perf-linux-4.14.33/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/wr08wn2y5zm76q9l1pns445a3dbmbsrm-perf-linux-4.14.33-debug
patching script interpreter paths in /nix/store/wr08wn2y5zm76q9l1pns445a3dbmbsrm-perf-linux-4.14.33-debug
checking for references to /build in /nix/store/wr08wn2y5zm76q9l1pns445a3dbmbsrm-perf-linux-4.14.33-debug...
/nix/store/xgh6zvb9jav6hrqcsp8ck1la66y8w56w-perf-linux-4.14.33
```
