From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: broken link update
Date: Sat, 23 Nov 2019 20:39:52 +0000
Message-ID: <73984.c557830968@nixpkgs.nixlore.dev>
In-Reply-To: <73984@nixpkgs.nixlore.dev>
References: <73984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73984#issuecomment-557830968
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nix-prefetch-url on machines in the other parts of the world I still get
```
# nix-prefetch-url "http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg"
[20.5 MiB DL]
path is '/nix/store/hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg'
13xq34sb7383b37hwy076gnhf96prpk1b4087p87xnwswxbrisih
```
```
# nix-prefetch-url "http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg"
path is '/nix/store/hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg'
13xq34sb7383b37hwy076gnhf96prpk1b4087p87xnwswxbrisih
```
