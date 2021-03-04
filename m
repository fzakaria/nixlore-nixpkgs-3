From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS: regular problems again (unknown/captive APs)
Date: Thu, 04 Mar 2021 15:07:16 +0000
Message-ID: <63754.c790685097@nixpkgs.nixlore.dev>
In-Reply-To: <63754@nixpkgs.nixlore.dev>
References: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-790685097
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running into these issues too on 20.09. As other users have mentioned it is quite sporadic, but seems to usually happen following a rebuild and can usually be fixed by a reboot.

I have observed the same problems with and without resolved. I also use connman instead of NetworkManger, so this seems to not be a NM specific bug.
