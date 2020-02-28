From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme module will not fix ownership/mode if cert already exists and isn't newer
Date: Fri, 28 Feb 2020 23:40:00 +0000
Message-ID: <81335.c592779445@nixpkgs.nixlore.dev>
In-Reply-To: <81335@nixpkgs.nixlore.dev>
References: <81335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81335#issuecomment-592779445
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, shouldn't chmod 0640 suffice on the `*.pem` files?
