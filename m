From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: ibus IME does not work
Date: Thu, 10 Jan 2019 17:12:58 +0000
Message-ID: <53757.c453176507@nixpkgs.nixlore.dev>
In-Reply-To: <53757@nixpkgs.nixlore.dev>
References: <53757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53757#issuecomment-453176507
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, could you post the output of `echo $LANG` (and if possible also launch `signal-desktop` from the terminal to make sure that this value is actually used for Signal-Desktop)? IIRC this is how Signal-Desktop chooses the locale.
