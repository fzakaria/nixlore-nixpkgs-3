From: "apatil" <apatil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pptp package contains pptpsetup, which references pptpd, but not pptpd
Date: Wed, 09 Dec 2015 02:32:01 +0000
Message-ID: <11563.c163087279@nixpkgs.nixlore.dev>
In-Reply-To: <11563@nixpkgs.nixlore.dev>
References: <11563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11563#issuecomment-163087279
X-GitHub-Login: apatil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I thought at first, then I changed my mind, and now I think you're right. :) Pppd should probably be symlinked either way though.
