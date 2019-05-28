From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengl: provide swrast as fallback when no GL drivers are found
Date: Tue, 28 May 2019 23:02:08 +0000
Message-ID: <62177.c496721301@nixpkgs.nixlore.dev>
In-Reply-To: <62177@nixpkgs.nixlore.dev>
References: <62177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62177#issuecomment-496721301
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, quick high-level question. I just realized, will this only work for non-NixOS Linux users without extra setup, due to the X11 nature of libGLX_mesa.so? Maybe I'm missing something, but I didn't see any documentation telling macOS users to install XQuartz when they install nix.
