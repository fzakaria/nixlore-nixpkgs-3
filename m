From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra wrapper breaks `xpra start`
Date: Sat, 01 Sep 2018 17:19:08 +0000
Message-ID: <41106.c417874338@nixpkgs.nixlore.dev>
In-Reply-To: <41106@nixpkgs.nixlore.dev>
References: <41106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41106#issuecomment-417874338
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari i am getting the same error (invalid syntax). It seems like xpra is double wrapped (resulting in `..xpra-wrapper-wrapper`)
This currently results in xpra not working for me at all.
