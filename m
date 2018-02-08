From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R help.start() fails with 'invalid browser name, check options("browser").'
Date: Thu, 08 Feb 2018 21:24:55 +0000
Message-ID: <34748.c364253118@nixpkgs.nixlore.dev>
In-Reply-To: <34748@nixpkgs.nixlore.dev>
References: <34748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34748#issuecomment-364253118
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yep, that fixed it.  I thought that it was expecting something it the environment or a system-wide config file to have specified the browser, and that this was a hole in the way R was packaged for nix.  Sorry for the false alarm, and thanks for the quick response!  :)
