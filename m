From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Mon, 12 Sep 2016 17:34:44 +0000
Message-ID: <18209.c246427221@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246427221
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, @abbradar The error mentioned in https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246202704 also happens on 64bit. It's the same as this one: https://bugs.launchpad.net/ubuntu/+source/mumble/+bug/1056907

It does not prevent mumble from launching or working, just causes issues with the mumble game overlay.

It is unrelated to the failed test.
