From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildMavenPackage` with `buildOffline` and `manualMvnArtifacts` introduces unreproducibility
Date: Wed, 16 Dec 2026 18:37:17 +0000
Message-ID: <596041.c7781621521@nixpkgs.nixlore.dev>
In-Reply-To: <596041@nixpkgs.nixlore.dev>
References: <596041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596041#issuecomment-7781621521
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe i have the same issue: https://discourse.nixos.org/t/mvnhash-missmatch-after-a-while-in-nixpkgs/80096
I was still unable to reproduce the mvnHash mismatch until now. When it happens i will write what changed in the maven-deps.
