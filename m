From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Tue, 19 Mar 2019 23:05:00 +0000
Message-ID: <30582.c474618304@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-474618304
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either they just keep bumping their libcurl dependency or :man_shrugging: 
```wait4(-1, /nix/store/ixqpxf8npg8pcl07gif5pja93lhlm0gz-runescape-launcher-2.2.4/share/games/runescape-launcher/runescape: /nix/store/sxrvyv32c7p0mxda7vq74npdwvgi3nlj-runscape-env/lib/libcurl.so.4: no version information available (required by /nix/store/ixqpxf8npg8pcl07gif5pja93lhlm0gz-runescape-launcher-2.2.4/share/games/runescape-launcher/runescape)```
libcurl version used is 7.64.0
Any thoughts?

Edit: Might [this](https://askubuntu.com/a/830532/708324) be relevant?

And just in case: [relevant strace](https://pastebin.com/fi6HCX4V)
