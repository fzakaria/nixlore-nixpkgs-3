From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When fish is login shell `env: command not found` is printed on login
Date: Thu, 27 Apr 2017 14:16:14 +0000
Message-ID: <25141.c297726323@nixpkgs.nixlore.dev>
In-Reply-To: <25141@nixpkgs.nixlore.dev>
References: <25141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25141#issuecomment-297726323
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have this on 17.09.git.e993880, but I don't have fish included in environment.systemPackages. Could that be the problem? programs.fish.enable should be enough, I had many issues with fish while I added fish via systemPackages in the past.
