From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc-1.17.0 fails to build
Date: Tue, 07 Jan 2020 08:07:28 +0000
Message-ID: <76973.c571480465@nixpkgs.nixlore.dev>
In-Reply-To: <76973@nixpkgs.nixlore.dev>
References: <76973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76973#issuecomment-571480465
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure with the changes for structured attrs we could use shell expansion for `$PWD` like before.
Perhaps @globin @Ma27 @jtojnar could comment since the fix looks obvious.
