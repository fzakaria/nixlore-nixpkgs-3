From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 0.81.5 -> 0.82.0
Date: Sat, 10 Nov 2018 19:22:00 +0000
Message-ID: <50166.c437613088@nixpkgs.nixlore.dev>
In-Reply-To: <50166@nixpkgs.nixlore.dev>
References: <50166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50166#issuecomment-437613088
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now packaged their fork of the Python library but that lead to quite a lot of code duplication. We should either
* use `overridePythonAttrs` or
* remove the now unused `python.pkgs.python_openzwave`.

What's your opinion?

Also, should we simply use their fork's source code for our `openzwave` package? See https://github.com/OpenZWave/open-zwave/compare/master...home-assistant:hass for the difference.
