From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Sat, 30 Dec 2017 13:30:00 +0000
Message-ID: <33148.c354546391@nixpkgs.nixlore.dev>
In-Reply-To: <33148@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#issuecomment-354546391
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dammit. I am costing you more time after all 😝. Anyways my systems is `17.09.2320.68a8b335c86` (Hummingbird) with kernel 4.9.67 and arch x86_64.

Post-`nixos-collect-garbage`, I built the entire circus and get working binaries (see example below for bitscope.chart) but I am downloading the demo VirtualBox image to try it in there as well. Hopefully I can reproduce the error message to investigate this matter (from another machine). Might be that I need to add glibc to the library inputs. I was hoping that testing it in `nix-shell --pure` would guarantee that I would have everything necessary included in my package, but let's see if that's the case.

[![asciicast](https://asciinema.org/a/ae017f0SSrflyXjO5h0RzvnWt.png)](https://asciinema.org/a/ae017f0SSrflyXjO5h0RzvnWt)
