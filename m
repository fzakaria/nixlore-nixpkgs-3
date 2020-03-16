From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor Browser: can't play audio/video streams
Date: Mon, 16 Mar 2020 21:26:42 +0000
Message-ID: <82597.c599765791@nixpkgs.nixlore.dev>
In-Reply-To: <82597@nixpkgs.nixlore.dev>
References: <82597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82597#issuecomment-599765791
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that there is a `mediaSupport` parameter which is set to false by default. I guess this bug is actually intentional then.
