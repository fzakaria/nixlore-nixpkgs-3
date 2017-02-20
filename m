From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trytond: init at 4.2.1
Date: Mon, 20 Feb 2017 16:46:49 +0000
Message-ID: <22944.c281128335@nixpkgs.nixlore.dev>
In-Reply-To: <22944@nixpkgs.nixlore.dev>
References: <22944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22944#issuecomment-281128335
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did build the two python libraries with pythonXXPackages and also pypyPackages, on NixOS this was fully successful. On Darwin pypy itself is flagged as broken.

trytond itself depends on pydot which is flagged as py2 only at the moment. So I did not dig into that further. Trying out to update pydot might be an option, but I'd like to try that in a future PR to not let this one explode ;)

Any other check I should perform?
