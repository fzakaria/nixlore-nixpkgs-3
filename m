From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: init at 0.24.0
Date: Thu, 04 Oct 2018 17:35:32 +0000
Message-ID: <47864.c427105685@nixpkgs.nixlore.dev>
In-Reply-To: <47864@nixpkgs.nixlore.dev>
References: <47864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47864#issuecomment-427105685
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Presumably it must be possible to build this from source instead of unpacking the deb? Doing so would likely handle things like the rpath automatically.

I think that's strongly encouraged given how often we deal with binary package breakages. It's not a hard requirement though - we'd much rather have this package built from the deb than not available at all.

Brave is built on libchromiumcontent which would be nice to start building in Nixpkgs though (Electron also uses it IIRC).
