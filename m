From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Security] 16.03 ntpd vulnerable
Date: Tue, 12 Jul 2016 22:02:02 +0000
Message-ID: <16892.c232195510@nixpkgs.nixlore.dev>
In-Reply-To: <16892@nixpkgs.nixlore.dev>
References: <16892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16892#issuecomment-232195510
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Chrony seems to have a worse track record than openntpd: https://www.cvedetails.com/vulnerability-list/vendor_id-10533/product_id-18821/Tuxfamily-Chrony.html 

I switched back to openntpd.
