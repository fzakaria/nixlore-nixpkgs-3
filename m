From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dbus session changes break notifications with Dunst
Date: Fri, 29 May 2020 16:06:12 +0000
Message-ID: <88691.c636054927@nixpkgs.nixlore.dev>
In-Reply-To: <88691@nixpkgs.nixlore.dev>
References: <88691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88691#issuecomment-636054927
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I'm sending notifications:
`nix-shell -p libnotify --run ' notify-send "test"'`
