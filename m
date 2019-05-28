From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectacle: fix qdbus path in desktop shortcut
Date: Tue, 28 May 2019 20:36:33 +0000
Message-ID: <62170.c496679472@nixpkgs.nixlore.dev>
In-Reply-To: <62170@nixpkgs.nixlore.dev>
References: <62170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62170#issuecomment-496679472
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thanks for fixing this @nyanloutre :sparkle: , I find it best to hardcode the path to `qdbus` like this.
