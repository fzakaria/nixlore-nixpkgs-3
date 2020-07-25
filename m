From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X server runs as root
Date: Sat, 25 Jul 2020 03:59:51 +0000
Message-ID: <43984.c663804262@nixpkgs.nixlore.dev>
In-Reply-To: <43984@nixpkgs.nixlore.dev>
References: <43984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43984#issuecomment-663804262
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add a data point, this doesn't seem to be an issue with GDM.  For years I used LightDM, but, wondering whether some other display managers might not have this issue, I tried switching away from LightDM, and I found that the first other display manager I tried, GDM, indeed seems to run X as non-root, specifically running it under the account of the user who logs in.  I switched circa 2020-06-19 and have had no major problems.

cc @est31

Edit: I suppose GDM still isn't running X "as [...] an unprivileged user", though.
