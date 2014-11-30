From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: add fig
Date: Sun, 30 Nov 2014 16:12:40 +0000
Message-ID: <5151.c64990029@nixpkgs.nixlore.dev>
In-Reply-To: <5151@nixpkgs.nixlore.dev>
References: <5151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5151#issuecomment-64990029
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 3 packages that you override. That can be done in 3 lines of sed or 1, depending on how you want to tackle it. Maintaining two sets of libraries because search/replace is "too hacky" will turn into a pain in long run. Are you willing to maintain and take care of those libraries on long run? I'm currently spending quite some time on that and it's consuming.
