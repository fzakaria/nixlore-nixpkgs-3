From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-xmpp-http-upload: init at 178096c
Date: Tue, 22 May 2018 07:00:30 +0000
Message-ID: <40908.c390883952@nixpkgs.nixlore.dev>
In-Reply-To: <40908@nixpkgs.nixlore.dev>
References: <40908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40908#issuecomment-390883952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40908&attempt_id=83220788-2064-4ee5-a333-5484e671153e)

Attempted: purple-xmpp-http-upload

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3adzgg9sxwm5wqsq939y43cznq0s39mi-purple-xmpp-upload-178096cbfc9df165c2dc1677666439969d212b37
shrinking /nix/store/3adzgg9sxwm5wqsq939y43cznq0s39mi-purple-xmpp-upload-178096cbfc9df165c2dc1677666439969d212b37/lib/purple-2/jabber_http_file_upload.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3adzgg9sxwm5wqsq939y43cznq0s39mi-purple-xmpp-upload-178096cbfc9df165c2dc1677666439969d212b37/lib
patching script interpreter paths in /nix/store/3adzgg9sxwm5wqsq939y43cznq0s39mi-purple-xmpp-upload-178096cbfc9df165c2dc1677666439969d212b37
checking for references to /build in /nix/store/3adzgg9sxwm5wqsq939y43cznq0s39mi-purple-xmpp-upload-178096cbfc9df165c2dc1677666439969d212b37...
/nix/store/3adzgg9sxwm5wqsq939y43cznq0s39mi-purple-xmpp-upload-178096cbfc9df165c2dc1677666439969d212b37
```
