From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.23.0 -> 1.25.0
Date: Mon, 15 Jul 2019 12:35:04 +0000
Message-ID: <63234.c511383810@nixpkgs.nixlore.dev>
In-Reply-To: <63234@nixpkgs.nixlore.dev>
References: <63234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63234#issuecomment-511383810
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review per https://nixos.org/nixpkgs/manual/#sec-reviewing-contributions and top comment in https://raw.githubusercontent.com/NixOS/nixpkgs/master/.github/PULL_REQUEST_TEMPLATE.md .

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on `x86_64-linux`
- [ ] executables tested on `x86_64-linux`: *only `foomatic-rip`*
- [x] all depending packages build: *`splix`*

##### Comments

* Tests described above were performed after rebasing the pull request onto current `nixos-unstable` channel.
* Besides, I tested with a printer that uses `foomatic-rip`.  However, the test was performed on a NixOS 19.03 machine with only `cups-filters` updated to 1.25.0.  Printing works fine, like it does with 1.22.0.
