From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: add setupHook for deterministic build of .pyc in dependents
Date: Thu, 11 May 2017 15:56:27 +0000
Message-ID: <25707.c300834742@nixpkgs.nixlore.dev>
In-Reply-To: <25707@nixpkgs.nixlore.dev>
References: <25707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25707#issuecomment-300834742
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it not possible to turn (the equivalent of) `PYTHONHASHSEED` only for interface file generation?

If not, I imagine it shouln't be too hard to add that to upstream python, or patch this functionality in (but I assume a lot of people would like it)?
