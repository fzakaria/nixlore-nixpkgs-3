From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing service doesn't work with default settings
Date: Wed, 30 Mar 2016 21:57:23 +0000
Message-ID: <14304.c203654875@nixpkgs.nixlore.dev>
In-Reply-To: <14304@nixpkgs.nixlore.dev>
References: <14304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14304#issuecomment-203654875
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. I run it as my user because I keep synced folders in my home but it make sense running it as `syncthing` in `/var/lib/syncthing` and definitely should run out of the box.
Enabling syncthing should create the user `syncthing.user` and create/setting the ownership of `syncthing.dataDir` if it's not existing already.
I'll look into it, though I don't know how to do this exactly.
