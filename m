From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 14 May 2018 10:07:58 +0000
Message-ID: <39482.c388765545@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-388765545
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build meguca

Sorry I should have mention this earlier and you already put a lot of effort into this.
Adding 13k lines for a single package is not very economic. Therefore would it be possible to integrate client_deps into `pkgs/development/node-packages/node-packages-v6.json`? 
It also supports github tarballs and can be locked to specific versions. This way we can at least share dependencies across other node packages.
