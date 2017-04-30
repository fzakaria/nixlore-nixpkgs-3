From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlistore: remove reference to go
Date: Sun, 30 Apr 2017 15:21:39 +0000
Message-ID: <25346.c298238304@nixpkgs.nixlore.dev>
In-Reply-To: <25346@nixpkgs.nixlore.dev>
References: <25346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25346#issuecomment-298238304
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildGoPackage was not an option here? It removes this reference automatically. Not that you can still use a custom `buildPhase` in this case.
