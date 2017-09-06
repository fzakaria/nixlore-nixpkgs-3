From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Wed, 06 Sep 2017 15:34:24 +0000
Message-ID: <28987.c327522884@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327522884
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it doesn't, I believe `systemWide` defaults to false. Neither does `nm-openconnect` user for the network manager case.
