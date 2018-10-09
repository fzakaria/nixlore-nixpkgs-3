From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] apvlv: add .desktop file
Date: Tue, 09 Oct 2018 09:04:45 +0000
Message-ID: <48095.c428117246@nixpkgs.nixlore.dev>
In-Reply-To: <48095@nixpkgs.nixlore.dev>
References: <48095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48095#issuecomment-428117246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48095&attempt_id=1b73d652-7627-48aa-95f9-ee385fbbcbf2)

Attempted: apvlv

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/dnc1fd3xy18xqdww8bbsyiaxzf6lnbk2-apvlv-0.1.5/bin/apvlv
shrinking RPATHs of ELF executables and libraries in /nix/store/dnc1fd3xy18xqdww8bbsyiaxzf6lnbk2-apvlv-0.1.5
shrinking /nix/store/dnc1fd3xy18xqdww8bbsyiaxzf6lnbk2-apvlv-0.1.5/bin/.apvlv-wrapped
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dnc1fd3xy18xqdww8bbsyiaxzf6lnbk2-apvlv-0.1.5/bin
patching script interpreter paths in /nix/store/dnc1fd3xy18xqdww8bbsyiaxzf6lnbk2-apvlv-0.1.5
checking for references to /build in /nix/store/dnc1fd3xy18xqdww8bbsyiaxzf6lnbk2-apvlv-0.1.5...
/nix/store/dnc1fd3xy18xqdww8bbsyiaxzf6lnbk2-apvlv-0.1.5
```
