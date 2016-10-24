From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octave: darwin fix
Date: Mon, 24 Oct 2016 04:27:15 +0000
Message-ID: <19816.c255645644@nixpkgs.nixlore.dev>
In-Reply-To: <19816@nixpkgs.nixlore.dev>
References: <19816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19816#issuecomment-255645644
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look on the hydra the breakage goes back through all available history. One could git-bisect, but that might require a lot of building. This fixes the build and octave still knows that 2+2=4, so this is enough for my needs.
