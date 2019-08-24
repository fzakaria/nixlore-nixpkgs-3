From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Sat, 24 Aug 2019 23:50:51 +0000
Message-ID: <27065.c524588858@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-524588858
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys you can fetchGit import
![image](https://user-images.githubusercontent.com/11599075/63643848-abdbf500-c6da-11e9-941a-05697ae25d67.png)
this is my .config/nixpkgs/overlay.nix
and i just have `nixpkgs.overlays = import thatfile;`
Edit: just noticed, sorry for the necrobump
