From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Wed, 18 Jan 2017 00:29:52 +0000
Message-ID: <21953.c273345626@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273345626
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the modesetting driver is more stable. For the meantime I can only suggest to just remove the intel graphics driver line. There is not really a performance advantage. In theory it should improve 2D-Performance, but I could not tell the difference.
