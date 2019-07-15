From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtube-dl: 2019.07.12 -> 2019.07.16
Date: Mon, 15 Jul 2019 12:22:38 +0000
Message-ID: <64718.c511379992@nixpkgs.nixlore.dev>
In-Reply-To: <64718@nixpkgs.nixlore.dev>
References: <64718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64718#issuecomment-511379992
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review per https://nixos.org/nixpkgs/manual/#sec-reviewing-contributions and top comment in https://raw.githubusercontent.com/NixOS/nixpkgs/master/.github/PULL_REQUEST_TEMPLATE.md .

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [ ] all depending packages build: *only `mpv`*

##### Comments

* Notifying maintainer @enzime (other are already listed in reviewer list).
* Successfully tested `${youtube-dl}/bin/youtube-dl` with a YouTube video.
* Successfully tested `${mpv}/bin/mpv` with a YouTube video.
* Not tested many other depending packages.
* I support the request for backporting.
