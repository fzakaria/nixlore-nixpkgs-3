From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.2.2-1 doesn't start in GUI - QML not loaded properly
Date: Wed, 25 Sep 2019 07:29:20 +0000
Message-ID: <69402.c534892092@nixpkgs.nixlore.dev>
In-Reply-To: <69402@nixpkgs.nixlore.dev>
References: <69402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69402#issuecomment-534892092
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely adding `qtquickcontrols2` to `buildInputs` will fix this.
