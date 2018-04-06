From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yakuake: fails to launch when installed as user and as part of system configuration
Date: Fri, 06 Apr 2018 06:27:24 +0000
Message-ID: <38455.c379160694@nixpkgs.nixlore.dev>
In-Reply-To: <38455@nixpkgs.nixlore.dev>
References: <38455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38455#issuecomment-379160694
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I rebooted and it now Yakuake launches fine, it didn't start after I rebooted before I added the `libsForQt5.kglobalaccel` to my system package (after I had added KDE to it), so is this still a valid bug report? Like maybe Yakuake should come with a libsForQt5.kglobalaccel dependency.
