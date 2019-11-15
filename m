From: "waynee95" <waynee95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt plugin issue when using steam-run
Date: Fri, 15 Nov 2019 21:16:53 +0000
Message-ID: <73414.c554531683@nixpkgs.nixlore.dev>
In-Reply-To: <73414@nixpkgs.nixlore.dev>
References: <73414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73414#issuecomment-554531683
X-GitHub-Login: waynee95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working, by changing up the `RPG Maker MV.sh` file. 

It just had `LD_LIBRARY_PATH=$dirname` instead of `LD_LIBRARY_PATH=$dirname:$LD_LIBRARY_PATH`.
