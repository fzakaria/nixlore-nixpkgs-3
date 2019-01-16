From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Wed, 16 Jan 2019 15:39:54 +0000
Message-ID: <24563.c454824742@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-454824742
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find the easiest workaround to be the one @ttuegel [posted](https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-315056605). After disabling session restore and restarting a KDE session, you can then re-enable session restore, and everything will behave just like before.
