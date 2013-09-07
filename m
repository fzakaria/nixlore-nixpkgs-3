From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce suspend hibernate gone
Date: Sat, 07 Sep 2013 19:18:13 +0000
Message-ID: <940.c24007812@nixpkgs.nixlore.dev>
In-Reply-To: <940@nixpkgs.nixlore.dev>
References: <940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/940#issuecomment-24007812
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:(

I need the newer libusb1 for heimdall 1.4
How about upgrading upower?
Or maybe the (EOL) 3.9 kernel?

On Sat, Sep 7, 2013 at 9:02 PM, Sergey Mironov notifications@github.comwrote:

> Bingo! That's libusb1. Reverting to 1.0.9 helps. I'll send the request
> soon.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/940#issuecomment-24007539
> .
