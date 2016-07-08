From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autojump fails "undefined symbol: _PyCodecInfo_GetIncrementalEncoder"
Date: Fri, 08 Jul 2016 19:36:58 +0000
Message-ID: <16790.c231453022@nixpkgs.nixlore.dev>
In-Reply-To: <16790@nixpkgs.nixlore.dev>
References: <16790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16790#issuecomment-231453022
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you pastebin `env`?

try `LD_LIBRARY_PATH= nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/bin/python -c "import io"`
