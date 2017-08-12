From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer wrapper broken
Date: Sat, 12 Aug 2017 06:24:47 +0000
Message-ID: <28175.c321961074@nixpkgs.nixlore.dev>
In-Reply-To: <28175@nixpkgs.nixlore.dev>
References: <28175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28175#issuecomment-321961074
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is where `$program_PATH` is supposed to be created:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap.sh#L9
