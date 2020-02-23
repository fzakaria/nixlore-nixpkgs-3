From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cozette: Init at 1.5.1
Date: Sun, 23 Feb 2020 23:46:56 +0000
Message-ID: <80913.c590131044@nixpkgs.nixlore.dev>
In-Reply-To: <80913@nixpkgs.nixlore.dev>
References: <80913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80913#issuecomment-590131044
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was looking into packaging this myself, but wanted to try building it from source. As you can probably tell, that didn't go according to plan, so thanks for picking this up!

I think it's fine not to build from source for a font. Given the package is simply copying files it could even be a fixed output derivation.
