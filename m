From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Mon, 24 Jun 2019 22:56:45 +0000
Message-ID: <63738.r253692316@nixpkgs.nixlore.dev>
In-Reply-To: <63738@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#pullrequestreview-253692316
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it and could successfully run the tetris example in a nix-shell with `freetype curl glfw`. Because of vlang/v#542 I also had to copy the font to my working directory.
