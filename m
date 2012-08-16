From: "noahl" <noahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package perl-Compress-Raw-Zlib build not isolated
Date: Thu, 16 Aug 2012 22:07:31 +0000
Message-ID: <107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107
X-GitHub-Login: noahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building the package 'perl-Compress-Raw-Zlib' on OS X 10.6.8, the builder tells me that my version of the zlib header file (1.2.7) doesn't match the version of zlib I have installed (1.2.3).

I think this means the build environment is being contaminated by the operating system's built-in libraries.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107
