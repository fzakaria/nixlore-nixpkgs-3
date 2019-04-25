From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testssl: 2.9.5-7 -> 3.0rc5
Date: Thu, 25 Apr 2019 11:08:40 +0000
Message-ID: <60183.c486628784@nixpkgs.nixlore.dev>
In-Reply-To: <60183@nixpkgs.nixlore.dev>
References: <60183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60183#issuecomment-486628784
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mind patching the main script as well to get rid of the ugly ```.testssl.sh-wrapped``` name:
```
~ $ testssl.sh --help | head
     ".testssl.sh-wrapped [options] <URI>"    or    ".testssl.sh-wrapped <options>"


".testssl.sh-wrapped <options>", where <options> is:

     --help                        what you're looking at
     -b, --banner                  displays banner + version of .testssl.sh-wrapped
     -v, --version
```
