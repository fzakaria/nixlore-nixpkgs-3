From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS usage with gutenprint should be more straightful
Date: Tue, 08 Mar 2016 15:41:57 +0000
Message-ID: <4680.c193828467@nixpkgs.nixlore.dev>
In-Reply-To: <4680@nixpkgs.nixlore.dev>
References: <4680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4680#issuecomment-193828467
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I added my printer again recently, the gutenprint ppds where directly accessible from the interface, so all one has to do now is add gutenprint to `services.printing.drivers`.

I just noticed there is `services.printing.gutenprint` now. Huzzah!
