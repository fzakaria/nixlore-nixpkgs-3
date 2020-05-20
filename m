From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciao: init at 1.19.0
Date: Wed, 20 May 2020 16:23:51 +0000
Message-ID: <85986.r415494889@nixpkgs.nixlore.dev>
In-Reply-To: <85986@nixpkgs.nixlore.dev>
References: <85986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85986#pullrequestreview-415494889
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds and the [hello world example](https://ciao-lang.org/ciao/build/doc/ciao.html/ciao-shell.html#7) works :)

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on Nixos x86-64
- [x] executables tested on Nixos x86-64 (ran each executable with `--help`, they all either printed help info or complained of not understanding the flag :D)
- [x] `meta.description` is set and fits guidelines
- [ ] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] source is fetched using the appropriate function
- [x] phases are respected
