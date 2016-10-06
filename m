From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pythonFull vs. python distinction causes (me) a lot of pain
Date: Thu, 06 Oct 2016 18:23:24 +0000
Message-ID: <19255.c252047183@nixpkgs.nixlore.dev>
In-Reply-To: <19255@nixpkgs.nixlore.dev>
References: <19255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19255#issuecomment-252047183
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A disadvantage of using multiple outputs is also that `nix-shell -p python3 python3.tkinter` won't give `tkinter` on `PYTHONPATH`. If we instead build `tkinter` like we do other modules (or use the approach done with 2.7) that should be possible.
