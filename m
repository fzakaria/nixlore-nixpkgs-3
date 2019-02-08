From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added some reasonable defaults to LIRC's module
Date: Fri, 08 Feb 2019 14:56:27 +0000
Message-ID: <53795.c461828915@nixpkgs.nixlore.dev>
In-Reply-To: <53795@nixpkgs.nixlore.dev>
References: <53795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53795#issuecomment-461828915
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My configuration file looks as follows:
> 
> ```
> [lircd]
> driver = ftdi
> device = product=0x6015
> ```
> I set none of the default values in my configuration file without any problems. Could you please specify which problems you have?

Sorry for the late reply, I've been swamped.
Without the default settings that I added LIRC was unable to access any of the drivers which it is normally packaged with.
