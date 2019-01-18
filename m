From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: 3.14.0-04 -> 3.15.0-01
Date: Fri, 18 Jan 2019 14:05:02 +0000
Message-ID: <53927.c455556648@nixpkgs.nixlore.dev>
In-Reply-To: <53927@nixpkgs.nixlore.dev>
References: <53927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53927#issuecomment-455556648
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would I test this?

```
[nix-shell:~/.cache/nix-review/pr-53927]$ nexus start
mkdir: cannot create directory ‘/nix/store/w73fmg6p49y27dk1nwhjsps7vwbizy9m-nexus-3.15.0-01.’: Read-only file system
mkdir: cannot create directory ‘/nix/store/w73fmg6p49y27dk1nwhjsps7vwbizy9m-nexus-3.15.0-01.’: Read-only file system
Starting nexus

[nix-shell:~/.cache/nix-review/pr-53927]$ nexus status
mkdir: cannot create directory ‘/nix/store/w73fmg6p49y27dk1nwhjsps7vwbizy9m-nexus-3.15.0-01.’: Read-only file system
mkdir: cannot create directory ‘/nix/store/w73fmg6p49y27dk1nwhjsps7vwbizy9m-nexus-3.15.0-01.’: Read-only file system
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=lcd -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel
nexus is stopped.
```
