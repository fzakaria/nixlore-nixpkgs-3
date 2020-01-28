From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breeze icons missing in digikam, qt5ct
Date: Tue, 28 Jan 2020 12:59:50 +0000
Message-ID: <78225.c579233873@nixpkgs.nixlore.dev>
In-Reply-To: <78225@nixpkgs.nixlore.dev>
References: <78225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78225#issuecomment-579233873
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, 

``` XDG_DATA_DIRS=~/.nix-profile/share XDG_CURRENT_DESKTOP=kde QT_QPA_PLATFORMTHEME="qt5ct" qt5ct```

does allow ```qt5ct``` to see the icons. Next I'll investigate the ```XDG_DATA_DIRS``` setup.

Thank you.
