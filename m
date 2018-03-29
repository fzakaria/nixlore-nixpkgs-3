From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: 0.17.1 -> 0.18
Date: Thu, 29 Mar 2018 16:19:58 +0000
Message-ID: <38050.c377289889@nixpkgs.nixlore.dev>
In-Reply-To: <38050@nixpkgs.nixlore.dev>
References: <38050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38050#issuecomment-377289889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38050&attempt_id=b1a095ba-4926-4e99-8560-63d9dadeee51)

Attempted: gitAndTools.stgit

Partial log (click to expand)
```
copying contrib/stgbashprompt.sh -> /nix/store/kbc1fkqqm4m90pl6l5aqd778nj5w2y11-stgit-0.18/share/stgit/contrib
creating /nix/store/kbc1fkqqm4m90pl6l5aqd778nj5w2y11-stgit-0.18/share/stgit/completion
copying stgit-completion.bash -> /nix/store/kbc1fkqqm4m90pl6l5aqd778nj5w2y11-stgit-0.18/share/stgit/completion
running install_egg_info
Writing /nix/store/kbc1fkqqm4m90pl6l5aqd778nj5w2y11-stgit-0.18/lib/python2.7/site-packages/stgit-unknown_version-py2.7.egg-info
post-installation fixup
/nix/store/kbc1fkqqm4m90pl6l5aqd778nj5w2y11-stgit-0.18
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kbc1fkqqm4m90pl6l5aqd778nj5w2y11-stgit-0.18/lib  /nix/store/kbc1fkqqm4m90pl6l5aqd778nj5w2y11-stgit-0.18/bin
patching script interpreter paths in /nix/store/kbc1fkqqm4m90pl6l5aqd778nj5w2y11-stgit-0.18
```
