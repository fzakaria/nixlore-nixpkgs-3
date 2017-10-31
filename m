From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mht2htm: init at 1.8.1.35
Date: Tue, 31 Oct 2017 09:14:11 +0000
Message-ID: <31020.c340703180@nixpkgs.nixlore.dev>
In-Reply-To: <31020@nixpkgs.nixlore.dev>
References: <31020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31020#issuecomment-340703180
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dunno if it is worth it to create a `lazbuild` wrapper with `lazarusdir` pre-set. Creating a `buildPhase` feels like an overkill, to be honest.
