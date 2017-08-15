From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS: PPD version is not compatible with Gutenprint
Date: Tue, 15 Aug 2017 12:33:20 +0000
Message-ID: <28273.c322454110@nixpkgs.nixlore.dev>
In-Reply-To: <28273@nixpkgs.nixlore.dev>
References: <28273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28273#issuecomment-322454110
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos We are aware of this problem; because of this you need instead to set `printing.gutenprint = true` which adds autoupdating of PPD drivers.

Maybe we can somehow detect `gutenprint ` in drivers instead? For example, `meta.gutenprint = true`.
