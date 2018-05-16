From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl2048: 0.3.1 -> 0.4.0
Date: Wed, 16 May 2018 21:54:47 +0000
Message-ID: <40567.c389678225@nixpkgs.nixlore.dev>
In-Reply-To: <40567@nixpkgs.nixlore.dev>
References: <40567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40567#issuecomment-389678225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40567&attempt_id=d24a1b45-e462-4298-af39-a8a40d5ae475)

Attempted: tcl2048

Partial log (click to expand)
```
/nix/store/4h15jv7xpjprd08dxvfsl7vpllg2pl86-tcllib-1.19/bin/nnslog: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/krssm4n87qh0k511qbhcbcq8h4x7zbxp-tcl-8.6.6/bin/tclsh"
/nix/store/4h15jv7xpjprd08dxvfsl7vpllg2pl86-tcllib-1.19/bin/nnsd: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/krssm4n87qh0k511qbhcbcq8h4x7zbxp-tcl-8.6.6/bin/tclsh"
/nix/store/4h15jv7xpjprd08dxvfsl7vpllg2pl86-tcllib-1.19/bin/nns: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/krssm4n87qh0k511qbhcbcq8h4x7zbxp-tcl-8.6.6/bin/tclsh"
/nix/store/4h15jv7xpjprd08dxvfsl7vpllg2pl86-tcllib-1.19/bin/dtplite: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/krssm4n87qh0k511qbhcbcq8h4x7zbxp-tcl-8.6.6/bin/tclsh"
checking for references to /build in /nix/store/4h15jv7xpjprd08dxvfsl7vpllg2pl86-tcllib-1.19...
building '/nix/store/03y1f1pcvh0l4d14qy0cpd41051rw9am-tcl2048-0.4.0.drv'...
installing
mkdir: created directory '/nix/store/0cd8bi32v4pib5qhh7mmkj8qfw79ww3v-tcl2048-0.4.0'
mkdir: created directory '/nix/store/0cd8bi32v4pib5qhh7mmkj8qfw79ww3v-tcl2048-0.4.0/bin'
/nix/store/0cd8bi32v4pib5qhh7mmkj8qfw79ww3v-tcl2048-0.4.0
```
