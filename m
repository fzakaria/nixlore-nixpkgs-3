From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups service: fix printing for chrome
Date: Fri, 23 Feb 2018 10:07:51 +0000
Message-ID: <35190.c367966066@nixpkgs.nixlore.dev>
In-Reply-To: <35190@nixpkgs.nixlore.dev>
References: <35190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35190#issuecomment-367966066
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange; at least on Ubuntu socket is placed there too. Not sure about "who creates it" part. Either way, why would our Chromium use `/var/run/cups.sock` instead?
