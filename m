From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Tue, 25 Aug 2015 13:01:59 +0000
Message-ID: <247.c134578085@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-134578085
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it won't work because `gnome-software` depends on packagekit. There's no abstraction layer for nix, right? So `gnome-software` wouldn't return results for substring searches
