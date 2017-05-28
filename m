From: "jarry9" <jarry9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser can not be download
Date: Sun, 28 May 2017 16:34:19 +0000
Message-ID: <26184.c304525435@nixpkgs.nixlore.dev>
In-Reply-To: <26184@nixpkgs.nixlore.dev>
References: <26184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26184#issuecomment-304525435
X-GitHub-Login: jarry9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I test it without vpn or anything from Turkey. These links works properly:
https://thetorproject.github.io/gettor/

So I will type below commands ?

nix-prefetch-url https://github.com/TheTorProject/gettorbrowser/releases/download/v6.5.2/tor-browser-linux64-6.5.2_en-US.tar.xz 
&
ni-env -i tor-browser-bundle-bin
