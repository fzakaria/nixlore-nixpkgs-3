From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitmap fonts renamed with FreeType 2.7 update
Date: Mon, 27 Mar 2017 12:14:21 +0000
Message-ID: <24377.c289435721@nixpkgs.nixlore.dev>
In-Reply-To: <24377@nixpkgs.nixlore.dev>
References: <24377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24377#issuecomment-289435721
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It surely is due to my changes. That's surprising, though, because I *removed* most of our pre-configured substitutions. Fontconfig never ceases to amaze me.

Could you please post the output of `fc-pattern -c -d gohufont` and `FC_DEBUG=1 fc-match gohufont`?
