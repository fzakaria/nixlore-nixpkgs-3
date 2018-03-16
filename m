From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samsung printer (splix) - NixOS [doesn't work with stock ppd] v/s Raspbian [works - generates good ppd]
Date: Fri, 16 Mar 2018 19:57:07 +0000
Message-ID: <36876.c373827820@nixpkgs.nixlore.dev>
In-Reply-To: <36876@nixpkgs.nixlore.dev>
References: <36876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36876#issuecomment-373827820
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this works. Thanks for the detailed instructions and for fixing it so quickly!

NB: I had to do: 

`sudo nixos-rebuild switch -I nixpkgs=/home/nawal/data/tmp/nixpkgs`

(i.e. `-I nixpkgs=....`)

thanks
