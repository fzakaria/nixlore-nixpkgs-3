From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 4.12.0 -> 4.13.0
Date: Sun, 19 Apr 2020 00:51:30 +0000
Message-ID: <84370.c615996096@nixpkgs.nixlore.dev>
In-Reply-To: <84370@nixpkgs.nixlore.dev>
References: <84370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84370#issuecomment-615996096
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres This fails for my locally
```
Creating un-installer: /nix/store/6dlw9lzsdr055f93r4y9whv998qasl52-calibre-4.13.0/bin/calibre-uninstall


calibre successfully installed. You can start it by running the command calibre
* install took 25.1 seconds
glibPreFixupPhase
qtOwnPathsHook
glibPreFixupPhase
post-installation fixup
sed: no input files
builder for '/nix/store/nb3b0isr9kbm0hdbybgwcvlpq4vp1f8f-calibre-4.13.0.drv' failed with exit code 4
error: build of '/nix/store/nb3b0isr9kbm0hdbybgwcvlpq4vp1f8f-calibre-4.13.0.drv' failed
```
