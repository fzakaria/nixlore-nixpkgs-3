From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tar references gzip out of the path.
Date: Tue, 11 Oct 2016 13:40:14 +0000
Message-ID: <13783.c252919383@nixpkgs.nixlore.dev>
In-Reply-To: <13783@nixpkgs.nixlore.dev>
References: <13783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13783#issuecomment-252919383
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you suggest to replace all of substituteInPlace in sources and provide all referenced programs with $PATH?

I believe that both approaches have their merits. A hard-coded path is fine, too. It doesn't seem like anyone would gain anything by replacing those path by reliance on $PATH instead.
