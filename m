From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: adds ability to add custom patches
Date: Tue, 19 Sep 2017 09:37:35 +0000
Message-ID: <29108.c330485549@nixpkgs.nixlore.dev>
In-Reply-To: <29108@nixpkgs.nixlore.dev>
References: <29108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29108#issuecomment-330485549
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also expose `conf` the same way and I would still called it ` config.slock.extraPatches` there because we might need to add patches too in future.
