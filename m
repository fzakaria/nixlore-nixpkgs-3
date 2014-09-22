From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of builderDefsPackage
Date: Mon, 22 Sep 2014 17:36:33 +0000
Message-ID: <4210.c56409643@nixpkgs.nixlore.dev>
In-Reply-To: <4210@nixpkgs.nixlore.dev>
References: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210#issuecomment-56409643
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c could you give an example? Are you talking about `"--with-x-app-defaults=\${out}/share/xscreensaver/app-defaults"`?

Yes, I remember three very nice classic rewrites of this line that 
didn't work…

I have no less ugly way than to put this assignment into preConfigure.
