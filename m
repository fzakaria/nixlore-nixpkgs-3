From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: share node-env.nix, add elm-live & elm-xref
Date: Tue, 27 Aug 2019 20:01:44 +0000
Message-ID: <67439.c525459909@nixpkgs.nixlore.dev>
In-Reply-To: <67439@nixpkgs.nixlore.dev>
References: <67439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67439#issuecomment-525459909
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I think I got it. Seems there is some problem with elm-analyse@0.16.4 pinning version to 0.16.3 fixes `nix-build -A elmPackages` on my machine. I've squshed commits to one.
