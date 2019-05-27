From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acts: init at 1.3
Date: Mon, 27 May 2019 19:30:22 +0000
Message-ID: <54381.c496291235@nixpkgs.nixlore.dev>
In-Reply-To: <54381@nixpkgs.nixlore.dev>
References: <54381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54381#issuecomment-496291235
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to get the config also from the current working directory (CWD) so I guess a package is sufficient for now. But if you want to also add a service, I won't stop you :)

Edit: I tested it, if you fix the 2 minor syntax things I will merge it
