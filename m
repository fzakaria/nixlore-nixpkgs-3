From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: add option for setting php.ini file
Date: Wed, 18 Jun 2014 21:08:17 +0000
Message-ID: <2980.c46494369@nixpkgs.nixlore.dev>
In-Reply-To: <2980@nixpkgs.nixlore.dev>
References: <2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2980#issuecomment-46494369
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM - prior to this you had to do terrible shit like set `systemd.services.phpfpm.environment` to include `PHPRC`, which was quite annoying.
