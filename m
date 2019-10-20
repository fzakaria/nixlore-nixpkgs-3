From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: High CPU utilization in Blueman 2.1.1 and no tray-icon
Date: Sun, 20 Oct 2019 04:20:25 +0000
Message-ID: <71421.c544219332@nixpkgs.nixlore.dev>
In-Reply-To: <71421@nixpkgs.nixlore.dev>
References: <71421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71421#issuecomment-544219332
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm asking this because, the module adds configuration for the systemd services, which I suspect were added in newer releases.

So your system won't have the services `blueman-applet.service` or `blueman-mechanism.service` running. Which could likely be why the applet is gone for you.
