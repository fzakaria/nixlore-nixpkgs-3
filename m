From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lftp: 4.8.2 -> 4.8.3
Date: Sun, 12 Nov 2017 02:12:33 +0000
Message-ID: <31542.r75947286@nixpkgs.nixlore.dev>
In-Reply-To: <31542@nixpkgs.nixlore.dev>
References: <31542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31542#pullrequestreview-75947286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-linux

```
shrinking /nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3/bin/lftp
gzipping man pages under /nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3/share/man/
stripping (with flags -S) in /nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3/lib  /nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3/bin 
patching script interpreter paths in /nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3
/nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3/share/lftp/import-netscape: interpreter directive changed from "/bin/sh" to "/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/sh"
/nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3/share/lftp/xdg-move: interpreter directive changed from "/bin/bash" to "/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/bash"
/nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3/share/lftp/import-ncftp: interpreter directive changed from "/bin/sh" to "/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/sh"
/nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3/bin/lftpget: interpreter directive changed from "/bin/sh" to "/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-lftp-4.8.3.drv-0 in /nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3...
/nix/store/0f6zcq71k0mbd7lnlf9h3aawhjw0airm-lftp-4.8.3
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
