From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Fetch one of
Date: Sat, 29 Oct 2016 16:51:10 +0000
Message-ID: <19582.c257102393@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-257102393
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm sry for late reply. vacations got in the way :)

firefox-bin: i think per locale we valid case we will also have with other binary sources. eg. openoffice/libreoffice/skype/... no everybody defaults to english. trying to setup things for my family (slovenian) i can see that we are missing some and i expect we will need to fix them in future.

as for the NIXON. i dont really see the advantage of it over JSON. i actually see JSON as a format that every language can produce, while for NIXOS every language will have to create some sort of library. also JSON can be easily read by nix via `readJSON`. on the end it is just data and having it in NIXON or JSON deosn't really matter, what matters is more how much more work it gives us.

the most time consuming part of implementing this is going to be many updating scripts that we need to write and i see that holding the real value. also one person will never be able to do it. for this i think we will need to change contributions guide and require that everybody that writes an update or new package also writes and update script.
