From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: High CPU utilization in Blueman 2.1.1 and no tray-icon
Date: Mon, 21 Oct 2019 07:38:08 +0000
Message-ID: <71421.c544388836@nixpkgs.nixlore.dev>
In-Reply-To: <71421@nixpkgs.nixlore.dev>
References: <71421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71421#issuecomment-544388836
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah. It is a broken installation but IMHO, well written software should handle everything up to hardware failure gracefully. There might be also other reasons why the service might not be available, being accidentally disabled comes to mind.

Exactly, it should be failing gracefully instead of eating up your cpu like here. Currently doesn't communicate essential services are not running.
