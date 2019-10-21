From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: High CPU utilization in Blueman 2.1.1 and no tray-icon
Date: Mon, 21 Oct 2019 02:29:40 +0000
Message-ID: <71421.c544324872@nixpkgs.nixlore.dev>
In-Reply-To: <71421@nixpkgs.nixlore.dev>
References: <71421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71421#issuecomment-544324872
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I believe that's just because without the module the needed systemd services aren't running.
Do you think an issue should be opened for it to straight fail if the services aren't running?
