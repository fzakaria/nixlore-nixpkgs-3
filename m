From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminus_font is not correctly installed
Date: Mon, 01 Mar 2021 21:03:17 +0000
Message-ID: <41423.c788280833@nixpkgs.nixlore.dev>
In-Reply-To: <41423@nixpkgs.nixlore.dev>
References: <41423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41423#issuecomment-788280833
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce:
```
$ fc-list | grep -i terminus
/nix/store/y14ya59v9xh4c0zigf4r1rl55g3zp77h-terminus-font-4.48/share/fonts/misc/ter-u16v.otb: Terminus:style=Bold
/nix/store/y14ya59v9xh4c0zigf4r1rl55g3zp77h-terminus-font-4.48/share/fonts/misc/ter-u24n.otb: Terminus:style=Regular
/nix/store/y14ya59v9xh4c0zigf4r1rl55g3zp77h-terminus-font-4.48/share/fonts/misc/ter-u14v.otb: Terminus:style=Bold
/nix/store/y14ya59v9xh4c0zigf4r1rl55g3zp77h-terminus-font-4.48/share/fonts/misc/ter-u20n.otb: Terminus:style=Regular
/nix/store/y14ya59v9xh4c0zigf4r1rl55g3zp77h-terminus-font-4.48/share/fonts/misc/ter-u22n.otb: Terminus:style=Regular
/nix/store/y14ya59v9xh4c0zigf4r1rl55g3zp77h-terminus-font-4.48/share/fonts/misc/ter-u14b.otb: Terminus:style=Bold
/nix/store/y14ya59v9xh4c0zigf4r1rl55g3zp77h-terminus-font-4.48/share/fonts/misc/ter-u16b.otb: Terminus:style=Bold
/nix/store/y14ya59v9xh4c0zigf4r1rl55g3zp77h-terminus-font-4.48/share/fonts/misc/ter-u12b.otb: Terminus:style=Bold
...
```
Closing.
