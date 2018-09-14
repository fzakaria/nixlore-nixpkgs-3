From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_flatpak:_0.99.3_=E2=86=92_1.0.2?=
Date: Fri, 14 Sep 2018 04:50:04 +0000
Message-ID: <46636.c421230203@nixpkgs.nixlore.dev>
In-Reply-To: <46636@nixpkgs.nixlore.dev>
References: <46636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46636#issuecomment-421230203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46636&attempt_id=4e03f333-e017-4b2f-a41f-81cf2c05bf30)

Attempted: tests.flatpak, tests.xdg-desktop-portal, tests.ostree

Partial log (click to expand)
```
machine# 127.0.0.1 - - [14/Sep/2018 04:49:56] "GET /test/objects/62/70232fd16d282e4fc2893db8c155333212a4a528b70bc018ca9666a38ab35e.filez HTTP/1.1" 200 -
machine# 127.0.0.1 - - [14/Sep/2018 04:49:56] "GET /test/objects/93/f70a6e5711a93528d8a39f676f3bc2b373a3b405244be3c59a3f0710a05835.filez HTTP/1.1" 200 -
machine# 127.0.0.1 - - [14/Sep/2018 04:49:56] "GET /test/objects/3f/811ac4761add48ad73a5ce7a4a0e545f31cea0ed3789f50031ae02ba26d188.filez HTTP/1.1" 200 -
machine# 127.0.0.1 - - [14/Sep/2018 04:49:56] "GET /test/objects/e4/ba8c9963b73bfb8207d55aa8982b539828cedd03070a7e1d2a54a1a52b01e1.filez HTTP/1.1" 200 -
machine# 127.0.0.1 - - [14/Sep/2018 04:49:56] "GET /test/objects/1a/8db38734dc71bfdabc07aee9c930c4da6887e4b73725da1a9ac8c44aa8e489.filez HTTP/1.1" 200 -
machine# 127.0.0.1 - - [14/Sep/2018 04:49:56] "GET /test/objects/83/0d9bbbf97536eae0e4b4c15ca7c42dd939cf2471b6eb8e9f7b4c5e7d00a199.filez HTTP/1.1" 200 -
machine# 127.0.0.1 - - [14/Sep/2018 04:49:56] "GET /test/objects/72/c38a2a5b9bd8f91de5655f0c57477f2a1300f5876d05de02eff4fcc1054eb7.filez HTTP/1.1" 200 -
machine# 127.0.0.1 - - [14/Sep/2018 04:49:56] "GET /test/objects/eb/874be9ae2206736eed07ab9f8096ad71182e5cc2dd9f7a49b68375065864e1.filez HTTP/1.1" 200 -
building of '/nix/store/s8g3kl9v6kdim9v3w4sl9pmdrml9p59b-vm-test-run-flatpak.drv' timed out after 1800 seconds
error: build of '/nix/store/kh9p1vcfqaw04fswhw09621pwflrb8l4-vm-test-run-ostree.drv', '/nix/store/s8g3kl9v6kdim9v3w4sl9pmdrml9p59b-vm-test-run-flatpak.drv' failed
```
