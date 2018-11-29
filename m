From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg packages don't cross compile
Date: Thu, 29 Nov 2018 02:17:39 +0000
Message-ID: <51178.c442680841@nixpkgs.nixlore.dev>
In-Reply-To: <51178@nixpkgs.nixlore.dev>
References: <51178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51178#issuecomment-442680841
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the output, I see that it requires pkgconfig and libxslt as nativeBuildInputs. I can try if you add those.
