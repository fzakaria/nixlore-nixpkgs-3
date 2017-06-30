From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't figure out how to install pip programs
Date: Fri, 30 Jun 2017 17:17:06 +0000
Message-ID: <26933.c312324279@nixpkgs.nixlore.dev>
In-Reply-To: <26933@nixpkgs.nixlore.dev>
References: <26933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26933#issuecomment-312324279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip is in `pythonPackages.pip` not in `python`. Also note, that the homepage, says it requires python3 not python2.
