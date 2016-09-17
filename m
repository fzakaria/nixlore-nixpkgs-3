From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mount a separate filesystem for /run/setuid-wrapper-dirs
Date: Sat, 17 Sep 2016 18:58:38 +0000
Message-ID: <18689.c247797705@nixpkgs.nixlore.dev>
In-Reply-To: <18689@nixpkgs.nixlore.dev>
References: <18689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18689#issuecomment-247797705
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mount `/var/setuid-wrappers`, but rather `/run/setuid-wrapper-dirs` -- we don't unmount it AFAIK.
