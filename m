From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mozo (menu editor) does not work in MATE
Date: Thu, 10 Jan 2019 16:27:04 +0000
Message-ID: <53758.c453159067@nixpkgs.nixlore.dev>
In-Reply-To: <53758@nixpkgs.nixlore.dev>
References: <53758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53758#issuecomment-453159067
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a red herring actually. If I get rid of `./autogen.sh` from the `debian/rules` file and use Debian's built-in autoconf machinery it still generates the python bindings. Our `./configure` script isn't even looking for Python.
