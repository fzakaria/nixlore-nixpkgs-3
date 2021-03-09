From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi frequently gives errors on `nixos-rebuild switch`
Date: Tue, 09 Mar 2021 19:25:12 +0000
Message-ID: <61424.c794340729@nixpkgs.nixlore.dev>
In-Reply-To: <61424@nixpkgs.nixlore.dev>
References: <61424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61424#issuecomment-794340729
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran that `journalctl` command on my auto-updating server, and the last time I see it reloading any `var-lib-unifi*` unit was June 7, 2020. This was before 3e7d650bcca2fb18cc05468878cbccfb06096f7b was merged. I’m rather surprised that it hasn’t had to reload more recently, since I do see more recent rebuilds of the associated derivation.
