From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos android sdk license
Date: Mon, 25 May 2020 21:30:47 +0000
Message-ID: <23910.c633721671@nixpkgs.nixlore.dev>
In-Reply-To: <23910@nixpkgs.nixlore.dev>
References: <23910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23910#issuecomment-633721671
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Limvot are you sure the SDK that's used for you is the packaged one? I was fooled there for a while, because I had a local.properties that pointed to a (writable) path in my home directory and between gradlew and android studio stuff worked - but not actually using the nix-provided SDKs.
