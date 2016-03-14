From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Mon, 14 Mar 2016 21:12:20 +0000
Message-ID: <13901.c196523655@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-196523655
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelmo Thanks for that tip about ServerKeychain. I needed to create a .crt .key -pair into /etc/cups/ssl to make it work. Now CUPS works and also Airprint discovery started working.

Now, only thing not working is the printer itself. CUPS gets it to make some noise, but eventually CUPS reports printing success without anything coming out of the printer. But this is probably a more usual issue with old USB-printers, and I expect to resolve it with some googling...

Probably I should now write down somewhere all the steps required for zeroconf and airprint...
