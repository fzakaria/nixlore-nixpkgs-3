From: "au-phiware" <au-phiware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: games cannot find `libsteam_api.so` in root of game folder
Date: Sat, 25 Jan 2020 04:37:58 +0000
Message-ID: <40209.c578376296@nixpkgs.nixlore.dev>
In-Reply-To: <40209@nixpkgs.nixlore.dev>
References: <40209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40209#issuecomment-578376296
X-GitHub-Login: au-phiware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to start the game by using `steam-run ./Launcher.sh` with an edited `Launcher.sh`:

```
LD_LIBRARY_PATH=.:$LD_LIBRARY_PATH
export LD_LIBRARY_PATH
./TheGame_NFML
```
