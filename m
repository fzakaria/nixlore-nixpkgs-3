From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Thu, 17 Dec 2015 09:39:10 +0000
Message-ID: <11740.c165398573@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-165398573
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest having a look at the [driver package](https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/linux/ati-drivers) if you haven't already, more likely to be an issue there (where the ugly hacks are) than in the module. 

I haven't used these drivers for over a year, so I'm unsure what state they're in at the moment, last update was made by @dfoxfranke
