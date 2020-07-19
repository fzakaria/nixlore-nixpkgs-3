From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sync-readme: init at 1.0
Date: Sun, 19 Jul 2020 15:54:39 +0000
Message-ID: <68670.r451143248@nixpkgs.nixlore.dev>
In-Reply-To: <68670@nixpkgs.nixlore.dev>
References: <68670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68670#pullrequestreview-451143248
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on linux x86_64
- [x] executables tested on linux x86_64
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ ] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected

One point:
1. would suggest placing this in `pkgs/development/tools/rust/cargo-sync-readme`
