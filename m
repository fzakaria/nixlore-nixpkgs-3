From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD/Pcbnew crashes in OpenGL mode
Date: Thu, 26 Jul 2018 12:46:27 +0000
Message-ID: <44057.c408085350@nixpkgs.nixlore.dev>
In-Reply-To: <44057@nixpkgs.nixlore.dev>
References: <44057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44057#issuecomment-408085350
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brodul, are you using Kicad built from a `nixpkgs` snapshot which is newer than your NixOS installation's `nixpkgs`?

I have seen this same behavior (including `glxgears` crashes) in this situation. I am currently using Kicad's unaccelerated canvas for this reason.
