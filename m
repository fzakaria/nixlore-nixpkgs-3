From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: swift-3.0.2
Date: Thu, 23 Feb 2017 18:18:33 +0000
Message-ID: <23110.c282075284@nixpkgs.nixlore.dev>
In-Reply-To: <23110@nixpkgs.nixlore.dev>
References: <23110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23110#issuecomment-282075284
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had problems building 3.0.2 reasonably, but I've packaged up 3.1 and it works for me :).

It's not merged yet (see: https://github.com/NixOS/nixpkgs/pull/22098), and requires building with sandbox enabled (but the result works without the sandbox, at least in my experience).  It's quite the big package to compile yourself, but if you want Swift goodness you might wanna give that a go.

LMK on that PR if you have any questions or problems with it.
