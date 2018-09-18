From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 5.1.0 -> 5.3.0
Date: Tue, 18 Sep 2018 17:32:56 +0000
Message-ID: <46843.c422481127@nixpkgs.nixlore.dev>
In-Reply-To: <46843@nixpkgs.nixlore.dev>
References: <46843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46843#issuecomment-422481127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46843&attempt_id=5a65ff2c-b4c0-490e-8706-8ce5cbfce624)

Attempted: mattermost

Partial log (click to expand)
```
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fzixdnf08cb81l18bb0064pnq1nvyll6-mattermost-server-5.3.0-bin/bin
patching script interpreter paths in /nix/store/fzixdnf08cb81l18bb0064pnq1nvyll6-mattermost-server-5.3.0-bin
checking for references to /build in /nix/store/fzixdnf08cb81l18bb0064pnq1nvyll6-mattermost-server-5.3.0-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
building '/nix/store/1692m89hajf831c5d98519bzx5dpxsql-mattermost-5.3.0.drv'...
created 6 symlinks in user environment
/nix/store/72frlmzgrvpvi5p70x7zkgby3k4yddag-mattermost-5.3.0
```
