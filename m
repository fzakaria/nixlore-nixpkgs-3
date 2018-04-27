From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow chromium build is blocking channels
Date: Fri, 27 Apr 2018 12:03:34 +0000
Message-ID: <39476.c384950279@nixpkgs.nixlore.dev>
In-Reply-To: <39476@nixpkgs.nixlore.dev>
References: <39476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39476#issuecomment-384950279
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still not a proper fix (if it even works). You can't have builds taking that much time (while blocking the release pipeline) if you need to release time critical patches. Something should still be done to speed up the build.

(sorry for being that annoying and critical guy :-) )
