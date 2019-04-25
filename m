From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity3d webgl build module error.
Date: Thu, 25 Apr 2019 11:56:48 +0000
Message-ID: <59830.c486641851@nixpkgs.nixlore.dev>
In-Reply-To: <59830@nixpkgs.nixlore.dev>
References: <59830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59830#issuecomment-486641851
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, Unity in the Unity Hub and nix package is a bit different.

If I install Unity as a Unity hub, the webgl build module is installed (and get an error when I use it).
Contrary..
If I install Unity with nix pkgs, you will notice that there is no webgl build module at all.

I will look at it too,
I'm currently trying to use the "unreal (ue4)" "unity3d" "houdini" set,
houdini was installable(latest version).
However, both unreal and unity3d failed.
