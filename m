From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.muffin: init at 4.4.2
Date: Sun, 26 Jan 2020 01:54:54 +0000
Message-ID: <78117.c578461218@nixpkgs.nixlore.dev>
In-Reply-To: <78117@nixpkgs.nixlore.dev>
References: <78117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78117#issuecomment-578461218
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there's some configure options we should be setting https://github.com/linuxmint/muffin/blob/bd0d7723bfb42ba33abf00e09d7564b386f468a0/debian/rules#L34, as recommended by upstream. https://github.com/linuxmint/muffin/pull/548#issuecomment-578316820
