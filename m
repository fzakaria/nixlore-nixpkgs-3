From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make mkDerivation lazier
Date: Tue, 17 Nov 2015 16:14:42 +0000
Message-ID: <11094.c157417400@nixpkgs.nixlore.dev>
In-Reply-To: <11094@nixpkgs.nixlore.dev>
References: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094#issuecomment-157417400
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #9305, Hydra can be addressed by settings [meta](https://github.com/Profpatsch/nixpkgs/commit/64f598fd559e354e02e3d9aba5343d4ce5b79ae5#diff-3c8a88619c3ca3d61eb0ce8794d9bb74R204).hydraPlatforms = [] if the derivation isn't valid.
