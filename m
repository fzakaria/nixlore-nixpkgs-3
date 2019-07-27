From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Init at 0.7.13
Date: Sat, 27 Jul 2019 10:07:31 +0000
Message-ID: <65432.r267463825@nixpkgs.nixlore.dev>
In-Reply-To: <65432@nixpkgs.nixlore.dev>
References: <65432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65432#pullrequestreview-267463825
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ARCHITECTURE = [ "NixOs x86_64" ]

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on ARCHITECTURE
- [x] executables tested on ARCHITECTURE
- [ ] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected
- [x] patches that are remotely available are fetched with `fetchpatch`

##### Comments

Did not know about the tool before. Looks pretty good!

Reviewed-by: jirkadanek <jirkadanek@users.noreply.github.com>
