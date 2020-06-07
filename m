From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Sun, 07 Jun 2020 03:32:36 +0000
Message-ID: <77714.c640151700@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-640151700
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer Which part does take so much memory. The evaluation or building? What process do you see in htop when it eats all the RAM?

It's when doing `nixpkgs-review` and i believe this causes a rebuild of pytorch, tensorflow, and a few other very heavy packages
