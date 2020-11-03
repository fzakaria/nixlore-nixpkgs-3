From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor Browser: add-ons disabled on start
Date: Tue, 03 Nov 2020 12:44:12 +0000
Message-ID: <83096.c721093973@nixpkgs.nixlore.dev>
In-Reply-To: <83096@nixpkgs.nixlore.dev>
References: <83096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83096#issuecomment-721093973
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fix for the noscript issue, feel free to check it out, and see if it works for you.
But the HTTPS Everywhere addon is loaded via a different mechanism I think?
At least on my system it used to work even with the 10.* version before this fix.
