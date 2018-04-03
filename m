From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.0.0 -> 5.0.2
Date: Tue, 03 Apr 2018 13:58:02 +0000
Message-ID: <38358.c378259443@nixpkgs.nixlore.dev>
In-Reply-To: <38358@nixpkgs.nixlore.dev>
References: <38358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38358#issuecomment-378259443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38358&attempt_id=ec35f508-52fa-405a-9770-0a64a9cd7d4a)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v46wlk4nm96pzvmmmin0mpd2h4ajq50r-dbeaver-ce-5.0.2
shrinking /nix/store/v46wlk4nm96pzvmmmin0mpd2h4ajq50r-dbeaver-ce-5.0.2/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/v46wlk4nm96pzvmmmin0mpd2h4ajq50r-dbeaver-ce-5.0.2/dbeaver/dbeaver
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v46wlk4nm96pzvmmmin0mpd2h4ajq50r-dbeaver-ce-5.0.2/bin
patching script interpreter paths in /nix/store/v46wlk4nm96pzvmmmin0mpd2h4ajq50r-dbeaver-ce-5.0.2
checking for references to /build in /nix/store/v46wlk4nm96pzvmmmin0mpd2h4ajq50r-dbeaver-ce-5.0.2...
/nix/store/v46wlk4nm96pzvmmmin0mpd2h4ajq50r-dbeaver-ce-5.0.2
```
