From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [18.03]: rustc build broken on i686
Date: Wed, 18 Apr 2018 13:58:57 +0000
Message-ID: <39110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39110
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`rustc` build appears to be broken on i686, resulting in a number of [hydra failures](https://hydra.nixos.org/eval/1449436). For example, look at `nixos.closures.xfce.i686-linux` or `nixos.tests.firefox.i686-linux` in linked hydra eval. 

## Technical details

`nixos-18.03.132050.0a97eb36be8`

--

/cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39110
