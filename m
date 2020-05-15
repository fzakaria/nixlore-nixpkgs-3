From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jugglinglab: init at 1.2
Date: Fri, 15 May 2020 13:27:33 +0000
Message-ID: <87875.r412636373@nixpkgs.nixlore.dev>
In-Reply-To: <87875@nixpkgs.nixlore.dev>
References: <87875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87875#pullrequestreview-412636373
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello, there :)

Thanks for taking the time to contribute a package to nixpkgs. I reviewed your PR and found a few small issues, which I added as comments. Here's a summary following [the review guide for new packages](https://nixos.org/nixpkgs/manual/#reviewing-contributions-new-packages).

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines (but not up-to-date)
- [x] package build on x86_64, NixOS
- [x] executables tested on x86_64, NixOS
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [ ] `meta.platforms` is set **MISSING**
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [ ] source is fetched using the appropriate function (no, fetchgit used for GitHub repo)
- [x] phases are respected
- [x] patches that are remotely available are fetched with `fetchpatch` (no patches)

##### Possible improvements

see code comments
