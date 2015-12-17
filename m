From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Benchmark NixOS configurations against CIS guidelines
Date: Thu, 17 Dec 2015 16:53:44 +0000
Message-ID: <11790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11790
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their benchmarks tend to be rather distro-specific, so their particular tests won't work on NixOS, but many of their higher-level guidelines can still apply if you step back a bit.

It would be nice to be able to automatically grade a NixOS configuration and keep track of how high we can go (SELinux for example isn't going to work).

https://benchmarks.cisecurity.org/tools2/linux/CIS_Red_Hat_Enterprise_Linux_7_Benchmark_v1.0.0.pdf
https://benchmarks.cisecurity.org/tools2/linux/CIS_CentOS_Linux_7_Benchmark_v1.1.0.pdf

cc @thoughtpolice and related to #7220

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11790
