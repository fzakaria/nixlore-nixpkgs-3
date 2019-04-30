From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-software: Failed to activate service 'org.freedesktop.PackageKit': timed out
Date: Tue, 30 Apr 2019 18:47:40 +0000
Message-ID: <60274.c488069854@nixpkgs.nixlore.dev>
In-Reply-To: <60274@nixpkgs.nixlore.dev>
References: <60274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60274#issuecomment-488069854
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes https://github.com/NixOS/nixpkgs/pull/60146 fixed this issue, one of things I tested.

Though there's a new error
![Screenshot from 2019-04-30 14 43 21](https://user-images.githubusercontent.com/28888242/56985562-9e609500-6b56-11e9-8235-351d207343af.png)
But I'm pretty sure that's expected because the backend does not support that.
