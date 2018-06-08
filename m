From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: 27 -> 28
Date: Fri, 08 Jun 2018 10:21:12 +0000
Message-ID: <41668.c395718685@nixpkgs.nixlore.dev>
In-Reply-To: <41668@nixpkgs.nixlore.dev>
References: <41668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41668#issuecomment-395718685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41668&attempt_id=bbf34ad8-b0da-41fe-9b8c-aed9016172ed)

Attempted: ngspice

Partial log (click to expand)
```
shrinking /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28/lib/ngspice/analog.cm
shrinking /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28/lib/ngspice/digital.cm
shrinking /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28/lib/ngspice/spice2poly.cm
shrinking /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28/bin/ngspice
shrinking /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28/bin/cmpp
gzipping man pages under /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28/lib  /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28/bin
patching script interpreter paths in /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28
checking for references to /build in /nix/store/9b17dx5jj055p28rs9gw1ix21l20cpcr-ngspice-28...
```
