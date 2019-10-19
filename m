From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Make sure it compiles with luajit
Date: Sat, 19 Oct 2019 10:57:42 +0000
Message-ID: <71292.c544128519@nixpkgs.nixlore.dev>
In-Reply-To: <71292@nixpkgs.nixlore.dev>
References: <71292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71292#issuecomment-544128519
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as we keep the awesome module API stable, I'm fine with the wrapper approach. As a bonus, it could remove a minor duplication between nixpkgs awesome module and [home-manager's one][1].

[1]: https://github.com/rycee/home-manager/blob/b1d8c0f9c38589dc777699425b3952452c8165eb/modules/services/window-managers/awesome.nix
