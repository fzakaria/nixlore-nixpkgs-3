From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add missing licenses
Date: Wed, 18 Jul 2018 15:55:36 +0000
Message-ID: <43716.c405982053@nixpkgs.nixlore.dev>
In-Reply-To: <43716@nixpkgs.nixlore.dev>
References: <43716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43716#issuecomment-405982053
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also gimp-with-plugins is symlinkJoin of gimp and some plug-ins. Should we make it inherit gimp’s meta?

I'm not sure if I can answer definitively on this but it makes sense to me to just do ```inherit (gimp) meta``` to me. I guess it's not as important to fix these wrapper because Nix will still have to evaluated the wrapped software.
