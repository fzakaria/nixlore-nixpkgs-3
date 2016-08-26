From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Print Test Page" in GNOME results in error
Date: Fri, 26 Aug 2016 16:30:41 +0000
Message-ID: <17990.c242784066@nixpkgs.nixlore.dev>
In-Reply-To: <17990@nixpkgs.nixlore.dev>
References: <17990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17990#issuecomment-242784066
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try wrapping `system-config-printer` with `CUPS_DATADIR=${cups-filters}/share/cups` (as @matthewbauer suggested but give it `cups-filters` instead) -- it may help.
