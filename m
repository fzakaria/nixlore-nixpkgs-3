From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5.dolphin: QPixmap problem
Date: Thu, 14 Jan 2016 09:41:48 +0000
Message-ID: <11556.c171587074@nixpkgs.nixlore.dev>
In-Reply-To: <11556@nixpkgs.nixlore.dev>
References: <11556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11556#issuecomment-171587074
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed now there are some icons but the main problem is still there :(
One thing might be interesting I forgot so far: I'm using awesome.
So I tried to run plasma and there it seems to work well. So maybe dolphin has a dependency that don't get loaded if it's executed in a standalone mode?
