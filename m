From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claurst: init at 0.1.7
Date: Thu, 17 Dec 2026 18:14:52 +0000
Message-ID: <557454.c7816060318@nixpkgs.nixlore.dev>
In-Reply-To: <557454@nixpkgs.nixlore.dev>
References: <557454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557454#issuecomment-7816060318
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we're a few versions behind upstream and we're also missing zstd. Otherwise, looks great!

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [ ] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched from an official or trusted location
- [x] source is fetched using the appropriate function
- [x] ~the motives for any special packaging choices are documented~
- [x] the list of `phases` is not overridden
- [x] ~when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.~
- [x] ~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~
- [x] ~patches that are remotely available are fetched rather than vendored~
