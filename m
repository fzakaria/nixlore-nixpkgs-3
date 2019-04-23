From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove nodejs-8_x for 19.09 release
Date: Tue, 23 Apr 2019 23:18:39 +0000
Message-ID: <60132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60132
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now `nodejs-8_x` is in maintenance  mode, while `nodejs-10_x` is the current active LTS version. According to the [nodejs release schedule](https://github.com/nodejs/Release/blob/f4ae92f443f57f4b8f0716859a9a64ba055caac4/README.md) `nodejs-8_x` will reach its end of life in December 2019 because at this date also OpenSSL-1.0.2 will be end of life.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60132
