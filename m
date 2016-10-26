From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 53 -> 54
Date: Wed, 26 Oct 2016 18:24:02 +0000
Message-ID: <19565.c256435247@nixpkgs.nixlore.dev>
In-Reply-To: <19565@nixpkgs.nixlore.dev>
References: <19565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19565#issuecomment-256435247
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link issue should be fixed, just running another build.
The issue with pepperflash seems, that google now wants to keep flashplayer updated via chrome://components https://forums.adobe.com/thread/2221587
If this works for NixOS as well, it would be net gain, otherwise, we need to devise a scheme to find out the most recent version of flash, in our `update.sh`. Adobe's download page doesn't seem very helpful about it.
