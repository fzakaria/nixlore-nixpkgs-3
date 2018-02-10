From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Sat, 10 Feb 2018 19:48:09 +0000
Message-ID: <34167.c364684422@nixpkgs.nixlore.dev>
In-Reply-To: <34167@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#issuecomment-364684422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34167&attempt_id=129aca6c-6051-472d-9224-50daa71798a9)

Partial log (click to expand)
```
/tmp/nix-build-screenkey-0.9.drv-0/source
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dy15wvpyr9ikyaz8fb73ha69ymfzd3al-screenkey-0.9
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dy15wvpyr9ikyaz8fb73ha69ymfzd3al-screenkey-0.9/lib  /nix/store/dy15wvpyr9ikyaz8fb73ha69ymfzd3al-screenkey-0.9/bin 
patching script interpreter paths in /nix/store/dy15wvpyr9ikyaz8fb73ha69ymfzd3al-screenkey-0.9
checking for references to /tmp/nix-build-screenkey-0.9.drv-0 in /nix/store/dy15wvpyr9ikyaz8fb73ha69ymfzd3al-screenkey-0.9...
wrapping `/nix/store/dy15wvpyr9ikyaz8fb73ha69ymfzd3al-screenkey-0.9/bin/screenkey'...
/nix/store/dy15wvpyr9ikyaz8fb73ha69ymfzd3al-screenkey-0.9
```
