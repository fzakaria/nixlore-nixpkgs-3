From: "maximsmol" <maximsmol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS: regular problems again (unknown/captive APs)
Date: Fri, 02 Dec 2022 18:50:08 +0000
Message-ID: <63754.c1335675534@nixpkgs.nixlore.dev>
In-Reply-To: <63754@nixpkgs.nixlore.dev>
References: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-1335675534
X-GitHub-Login: maximsmol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So using `networkmanager` (with `wpa-supplicant`) seems to have solved this for me for the case where the network autoconnects on boot

I'm not really sure what exactly the difference is with when I tested it last time, but it's a combination of having GPG set up in KDE wallet so the network can autoconnect + properly rebooting instead of just replacing the service
