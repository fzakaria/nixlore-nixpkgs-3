From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 21:15:00 +0000
Message-ID: <49416.c434082874@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434082874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=53608b06-b9a2-4dda-a530-527b989ed9ad)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
resolvers       | caching | preparing 'files' for '/nix/store/khpgixdp2nvni270mkv97sskpv85ahps-texlive-combined-full-2018/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/khpgixdp2nvni270mkv97sskpv85ahps-texlive-combined-full-2018/share/texmf' saved in '/nix/store/khpgixdp2nvni270mkv97sskpv85ahps-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/a412384cedfb094f9c6f0d682db20d62.lua'
system          | lua | compiling '/nix/store/khpgixdp2nvni270mkv97sskpv85ahps-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/a412384cedfb094f9c6f0d682db20d62.lua' into '/nix/store/khpgixdp2nvni270mkv97sskpv85ahps-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/a412384cedfb094f9c6f0d682db20d62.luc'
system          | lua | dumping '/nix/store/khpgixdp2nvni270mkv97sskpv85ahps-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/a412384cedfb094f9c6f0d682db20d62.lua' into '/nix/store/khpgixdp2nvni270mkv97sskpv85ahps-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/a412384cedfb094f9c6f0d682db20d62.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/khpgixdp2nvni270mkv97sskpv85ahps-texlive-combined-full-2018/share/texmf-var/luatex-cache/context/f919750633122078d706dd10f1cfd39b/trees/a412384cedfb094f9c6f0d682db20d62.luc'
mtxrun          |
mtxrun          | elapsed lua time: 4.822 seconds

/nix/store/rs296pad7pprdglc7mvnx00mmwx7i64k-texlive-combined-minimal-2018
/nix/store/khpgixdp2nvni270mkv97sskpv85ahps-texlive-combined-full-2018
```
