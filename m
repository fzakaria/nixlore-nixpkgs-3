From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trytond: init at 4.2.1
Date: Mon, 20 Feb 2017 20:13:16 +0000
Message-ID: <22944.c281171784@nixpkgs.nixlore.dev>
In-Reply-To: <22944@nixpkgs.nixlore.dev>
References: <22944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22944#issuecomment-281171784
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did build the two python libraries with pythonXXPackages and also pypyPackages, on NixOS this was fully successful. On Darwin pypy itself is flagged as broken.

Thanks for checking.

> trytond itself depends on pydot which is flagged as py2 only at the moment. So I did not dig into that further. Trying out to update pydot might be an option, but I'd like to try that in a future PR to not let this one explode ;)

If a dependency is disabled, and you that's no problem for you then that's ok.

> Any other check I should perform?

If packages build, and if the tests run then it's fine.
