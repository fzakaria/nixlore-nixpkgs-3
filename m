From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-editor: use qt's mkDerivation
Date: Fri, 01 Nov 2019 18:32:12 +0000
Message-ID: <72465.c548901707@nixpkgs.nixlore.dev>
In-Reply-To: <72465@nixpkgs.nixlore.dev>
References: <72465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72465#issuecomment-548901707
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, wrapping should happen in `preFixup`. Not the installPhase.
