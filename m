From: "ftpronk" <ftpronk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fatal error: 'os/availability.h' file not found #include <os/availability.h>
Date: Tue, 14 Mar 2017 15:31:32 +0000
Message-ID: <23859.c286458675@nixpkgs.nixlore.dev>
In-Reply-To: <23859@nixpkgs.nixlore.dev>
References: <23859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23859#issuecomment-286458675
X-GitHub-Login: ftpronk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mm..  I was assuming (probably wrongly?) that I would need a semi-impure build to allow linking with system libraries needed for the OpenGL rendering. But to be honest, I'm way out of my depth here with this low-level stuff.. (And discovering Nix at the same time, so that doesn't help)

Is there a way to have native OpenGL rendering support using pure nix packages?
