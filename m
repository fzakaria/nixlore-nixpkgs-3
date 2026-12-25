From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-fonts: 3.5.0 -> 3.5.1
Date: Fri, 25 Dec 2026 17:58:21 +0000
Message-ID: <607128.c8072867843@nixpkgs.nixlore.dev>
In-Reply-To: <607128@nixpkgs.nixlore.dev>
References: <607128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607128#issuecomment-8072867843
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 10a148196f941f371f313ab4f1de9fbf6b7c8476 → a7c7b704840708a4a2065eff9e1fac24584bb045
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 10a148196f941f371f313ab4f1de9fbf6b7c8476 --head 068b83c6f326251b78937a823fc438e0da81ede9 --patch 068b83c6f326251b78935
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 2 packages
- `nerd-fonts.monaspace`
- `nerd-fonts.open-dyslexic`

✅ → ✅ · 73 packages
- `caelestia-shell`
- `kitty.tests.default`
- `kitty`
- `nerd-fonts."m+"`
- `nerd-fonts._0xproto`
- `nerd-fonts._3270`
- `nerd-fonts.adwaita-mono`
- `nerd-fonts.agave`
- `nerd-fonts.annotationmono`
- `nerd-fonts.anonymice`
- `nerd-fonts.arimo`
- `nerd-fonts.atkynson-mono`
- `nerd-fonts.aurulent-sans-mono`
- `nerd-fonts.bigblue-terminal`
- `nerd-fonts.bitstream-vera-sans-mono`
- `nerd-fonts.blex-mono`
- `nerd-fonts.caskaydia-cove`
- `nerd-fonts.caskaydia-mono`
- `nerd-fonts.code-new-roman`
- `nerd-fonts.comic-shanns-mono`
- `nerd-fonts.commit-mono`
- `nerd-fonts.cousine`
- `nerd-fonts.d2coding`
- `nerd-fonts.daddy-time-mono`
- `nerd-fonts.dejavu-sans-mono`
- `nerd-fonts.departure-mono`
- `nerd-fonts.droid-sans-mono`
- `nerd-fonts.envy-code-r`
- `nerd-fonts.fantasque-sans-mono`
- `nerd-fonts.fira-code`
- `nerd-fonts.fira-mono`
- `nerd-fonts.geist-mono`
- `nerd-fonts.go-mono`
- `nerd-fonts.gohufont`
- `nerd-fonts.googlesanscode`
- `nerd-fonts.hack`
- `nerd-fonts.hasklug`
- `nerd-fonts.heavy-data`
- `nerd-fonts.hurmit`
- `nerd-fonts.im-writing`
- `nerd-fonts.inconsolata-go`
- `nerd-fonts.inconsolata-lgc`
- `nerd-fonts.inconsolata`
- `nerd-fonts.intone-mono`
- `nerd-fonts.iosevka-term-slab`
- `nerd-fonts.iosevka-term`
- `nerd-fonts.iosevka`
- `nerd-fonts.jetbrains-mono`
- `nerd-fonts.lekton`
- `nerd-fonts.liberation`
- `nerd-fonts.lilex`
- `nerd-fonts.martian-mono`
- `nerd-fonts.meslo-lg`
- `nerd-fonts.monofur`
- `nerd-fonts.monoid`
- `nerd-fonts.mononoki`
- `nerd-fonts.noto`
- `nerd-fonts.overpass`
- `nerd-fonts.profont`
- `nerd-fonts.proggy-clean-tt`
- `nerd-fonts.recursive-mono`
- `nerd-fonts.roboto-mono`
- `nerd-fonts.sauce-code-pro`
- `nerd-fonts.shure-tech-mono`
- `nerd-fonts.space-mono`
- `nerd-fonts.symbols-only`
- `nerd-fonts.terminess-ttf`
- `nerd-fonts.tinos`
- `nerd-fonts.ubuntu-mono`
- `nerd-fonts.ubuntu-sans`
- `nerd-fonts.ubuntu`
- `nerd-fonts.victor-mono`
- `nerd-fonts.zed-mono`

➖ → ✅ · 2 packages
- `nerd-fonts.monaspice`
- `nerd-fonts.opendyslexic`

### `aarch64-linux`

✅ → ➖ · 2 packages
- `nerd-fonts.monaspace`
- `nerd-fonts.open-dyslexic`

✅ → ✅ · 73 packages
- `caelestia-shell`
- `kitty.tests.default`
- `kitty`
- `nerd-fonts."m+"`
- `nerd-fonts._0xproto`
- `nerd-fonts._3270`
- `nerd-fonts.adwaita-mono`
- `nerd-fonts.agave`
- `nerd-fonts.annotationmono`
- `nerd-fonts.anonymice`
- `nerd-fonts.arimo`
- `nerd-fonts.atkynson-mono`
- `nerd-fonts.aurulent-sans-mono`
- `nerd-fonts.bigblue-terminal`
- `nerd-fonts.bitstream-vera-sans-mono`
- `nerd-fonts.blex-mono`
- `nerd-fonts.caskaydia-cove`
- `nerd-fonts.caskaydia-mono`
- `nerd-fonts.code-new-roman`
- `nerd-fonts.comic-shanns-mono`
- `nerd-fonts.commit-mono`
- `nerd-fonts.cousine`
- `nerd-fonts.d2coding`
- `nerd-fonts.daddy-time-mono`
- `nerd-fonts.dejavu-sans-mono`
- `nerd-fonts.departure-mono`
- `nerd-fonts.droid-sans-mono`
- `nerd-fonts.envy-code-r`
- `nerd-fonts.fantasque-sans-mono`
- `nerd-fonts.fira-code`
- `nerd-fonts.fira-mono`
- `nerd-fonts.geist-mono`
- `nerd-fonts.go-mono`
- `nerd-fonts.gohufont`
- `nerd-fonts.googlesanscode`
- `nerd-fonts.hack`
- `nerd-fonts.hasklug`
- `nerd-fonts.heavy-data`
- `nerd-fonts.hurmit`
- `nerd-fonts.im-writing`
- `nerd-fonts.inconsolata-go`
- `nerd-fonts.inconsolata-lgc`
- `nerd-fonts.inconsolata`
- `nerd-fonts.intone-mono`
- `nerd-fonts.iosevka-term-slab`
- `nerd-fonts.iosevka-term`
- `nerd-fonts.iosevka`
- `nerd-fonts.jetbrains-mono`
- `nerd-fonts.lekton`
- `nerd-fonts.liberation`
- `nerd-fonts.lilex`
- `nerd-fonts.martian-mono`
- `nerd-fonts.meslo-lg`
- `nerd-fonts.monofur`
- `nerd-fonts.monoid`
- `nerd-fonts.mononoki`
- `nerd-fonts.noto`
- `nerd-fonts.overpass`
- `nerd-fonts.profont`
- `nerd-fonts.proggy-clean-tt`
- `nerd-fonts.recursive-mono`
- `nerd-fonts.roboto-mono`
- `nerd-fonts.sauce-code-pro`
- `nerd-fonts.shure-tech-mono`
- `nerd-fonts.space-mono`
- `nerd-fonts.symbols-only`
- `nerd-fonts.terminess-ttf`
- `nerd-fonts.tinos`
- `nerd-fonts.ubuntu-mono`
- `nerd-fonts.ubuntu-sans`
- `nerd-fonts.ubuntu`
- `nerd-fonts.victor-mono`
- `nerd-fonts.zed-mono`

➖ → ✅ · 2 packages
- `nerd-fonts.monaspice`
- `nerd-fonts.opendyslexic`

### `aarch64-darwin`

✅ → ➖ · 2 packages
- `nerd-fonts.monaspace`
- `nerd-fonts.open-dyslexic`

✅ → ✅ · 71 packages
- `kitty`
- `nerd-fonts."m+"`
- `nerd-fonts._0xproto`
- `nerd-fonts._3270`
- `nerd-fonts.adwaita-mono`
- `nerd-fonts.agave`
- `nerd-fonts.annotationmono`
- `nerd-fonts.anonymice`
- `nerd-fonts.arimo`
- `nerd-fonts.atkynson-mono`
- `nerd-fonts.aurulent-sans-mono`
- `nerd-fonts.bigblue-terminal`
- `nerd-fonts.bitstream-vera-sans-mono`
- `nerd-fonts.blex-mono`
- `nerd-fonts.caskaydia-cove`
- `nerd-fonts.caskaydia-mono`
- `nerd-fonts.code-new-roman`
- `nerd-fonts.comic-shanns-mono`
- `nerd-fonts.commit-mono`
- `nerd-fonts.cousine`
- `nerd-fonts.d2coding`
- `nerd-fonts.daddy-time-mono`
- `nerd-fonts.dejavu-sans-mono`
- `nerd-fonts.departure-mono`
- `nerd-fonts.droid-sans-mono`
- `nerd-fonts.envy-code-r`
- `nerd-fonts.fantasque-sans-mono`
- `nerd-fonts.fira-code`
- `nerd-fonts.fira-mono`
- `nerd-fonts.geist-mono`
- `nerd-fonts.go-mono`
- `nerd-fonts.gohufont`
- `nerd-fonts.googlesanscode`
- `nerd-fonts.hack`
- `nerd-fonts.hasklug`
- `nerd-fonts.heavy-data`
- `nerd-fonts.hurmit`
- `nerd-fonts.im-writing`
- `nerd-fonts.inconsolata-go`
- `nerd-fonts.inconsolata-lgc`
- `nerd-fonts.inconsolata`
- `nerd-fonts.intone-mono`
- `nerd-fonts.iosevka-term-slab`
- `nerd-fonts.iosevka-term`
- `nerd-fonts.iosevka`
- `nerd-fonts.jetbrains-mono`
- `nerd-fonts.lekton`
- `nerd-fonts.liberation`
- `nerd-fonts.lilex`
- `nerd-fonts.martian-mono`
- `nerd-fonts.meslo-lg`
- `nerd-fonts.monofur`
- `nerd-fonts.monoid`
- `nerd-fonts.mononoki`
- `nerd-fonts.noto`
- `nerd-fonts.overpass`
- `nerd-fonts.profont`
- `nerd-fonts.proggy-clean-tt`
- `nerd-fonts.recursive-mono`
- `nerd-fonts.roboto-mono`
- `nerd-fonts.sauce-code-pro`
- `nerd-fonts.shure-tech-mono`
- `nerd-fonts.space-mono`
- `nerd-fonts.symbols-only`
- `nerd-fonts.terminess-ttf`
- `nerd-fonts.tinos`
- `nerd-fonts.ubuntu-mono`
- `nerd-fonts.ubuntu-sans`
- `nerd-fonts.ubuntu`
- `nerd-fonts.victor-mono`
- `nerd-fonts.zed-mono`

➖ → ✅ · 2 packages
- `nerd-fonts.monaspice`
- `nerd-fonts.opendyslexic`
