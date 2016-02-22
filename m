From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Printers
Date: Mon, 22 Feb 2016 17:58:32 +0000
Message-ID: <13300.c187294923@nixpkgs.nixlore.dev>
In-Reply-To: <13300@nixpkgs.nixlore.dev>
References: <13300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13300#issuecomment-187294923
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice that with recent updates it's enough just to have `services.printing.gutenprint = true` (and remove it from `drivers` if it's there) -- this will list all the supported printers in CUPS and also update PPDs on Gutenprint updates.
