From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only english language available in plasma regional settings
Date: Thu, 07 Jan 2021 07:33:46 +0000
Message-ID: <33987.c755941458@nixpkgs.nixlore.dev>
In-Reply-To: <33987@nixpkgs.nixlore.dev>
References: <33987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33987#issuecomment-755941458
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed for me with NixOS 19.09, see https://github.com/NixOS/nixpkgs/issues/37741#issuecomment-544139582 - it probably was a bug in plasma packaging that did not make the locale files available to the applications, and this issue can probably be closed. I always had `i18n.defaultLocale = "de_DE.UTF-8";`
