From: "ryukinix" <ryukinix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-open in plasma5 fails when multiple desktop files for the same firefox exist and some are invalid
Date: Mon, 30 Oct 2017 02:56:39 +0000
Message-ID: <24316.c340331150@nixpkgs.nixlore.dev>
In-Reply-To: <24316@nixpkgs.nixlore.dev>
References: <24316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24316#issuecomment-340331150
X-GitHub-Login: ryukinix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus how you fixed the .desktop generation on firefox nightly? I'm able to reproduce this issue even in another system (Arch Linux). This is pretty annoying because If I change the `Exec` line of `.desktop` file when I open the firefox it will say that firefox is not the default browser and will generated again a new `userapp-Nightly-<random>.desktop` file... I was wondering if is possible to configure that.
