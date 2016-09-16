From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.13.0 -> 0.14.0
Date: Fri, 16 Sep 2016 10:25:56 +0000
Message-ID: <18656.c247568037@nixpkgs.nixlore.dev>
In-Reply-To: <18656@nixpkgs.nixlore.dev>
References: <18656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18656#issuecomment-247568037
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a second, I have erased the third patch (although still not in mainline) without checking if it builds with it...

Edit: ok, 3rd patch is this: https://github.com/benjarobin/sddm/commit/7d05362e3c7c5945ad85b0176771bc1c5a370598 which fixes https://github.com/sddm/sddm/issues/501. However, in the issue page it seems already fixed in the mainline. Do you want me to try to merge it nonetheless?

Edit 2: Hmm, I could also include this fix: https://github.com/sddm/sddm/commit/ecb903e48822bd90650bdd64fe80754e3e9664cb
