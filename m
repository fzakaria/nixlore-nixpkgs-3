From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: many qt apps crash on launch??
Date: Thu, 01 Mar 2018 16:09:41 +0000
Message-ID: <36173.c369641719@nixpkgs.nixlore.dev>
In-Reply-To: <36173@nixpkgs.nixlore.dev>
References: <36173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36173#issuecomment-369641719
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed it too yesterday when building an application (mkvtoolnix) using 5.10. It sometimes says `Cannot mix incompatible Qt library (version 0x50a00) with this library (version 0x50a01)` before dumping core. I figured out it was picking some Qt plugin from my nix profile.
