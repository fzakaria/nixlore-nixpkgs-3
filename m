From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Sat, 25 Apr 2020 12:03:17 +0000
Message-ID: <82422.c619369021@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-619369021
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to easy and fast test this solution on current system? Fork of nixpkgs and rebuild with -I nixpkgs= take a lot of time. Overlays will work?
I can confirm problem is solved in VM by adding "--with-trust-paths=/etc/ssl/certs/ca-certificates.crt".
Also would you kindly take a look at that @worldofpeace and @hedning.
