From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser on ubuntu core dump
Date: Tue, 23 Feb 2021 10:39:59 +0000
Message-ID: <66755.c784105400@nixpkgs.nixlore.dev>
In-Reply-To: <66755@nixpkgs.nixlore.dev>
References: <66755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66755#issuecomment-784105400
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not exactly sure what the meaning of that variable is, but it looks like it's disabling hardware acceleration.
It may certainly work around the issue but it's not idea. I think the best solution, as of now, is to using [nixGL](https://github.com/guibou/nixGL) to use Nixpkgs drivers on non-NixOS too.
