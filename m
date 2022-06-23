From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Thu, 23 Jun 2022 07:59:13 +0000
Message-ID: <87909.c1164082464@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1164082464
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get a bit of incremental progress i'll collect packages known to fail here and possible links to fix them incrementally:
- [ ] enchant1:
  - [ ] incomplete wrapper shadowing: https://github.com/NixOS/nixpkgs/issues/178802 
    - [ ] cc-wrappers: https://github.com/NixOS/nixpkgs/pull/181724
  - [ ] invalid `OBJC` detection in `--host=` mode.
- [ ] radare2: https://github.com/NixOS/nixpkgs/pull/181724
- [x] fastjet-contrib: https://github.com/NixOS/nixpkgs/pull/181062
- [x] luarocks: https://github.com/NixOS/nixpkgs/pull/178689
- [x] ntl: https://github.com/NixOS/nixpkgs/pull/181061
