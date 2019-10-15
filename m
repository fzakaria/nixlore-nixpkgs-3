From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD 5 unable to render 3D models
Date: Tue, 15 Oct 2019 14:39:51 +0000
Message-ID: <49090.c542246532@nixpkgs.nixlore.dev>
In-Reply-To: <49090@nixpkgs.nixlore.dev>
References: <49090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49090#issuecomment-542246532
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you may need to `rm .config/kicad/kicad_common` so it'll update the paths there on the next start (or do so manually)
