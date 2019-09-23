From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Mon, 23 Sep 2019 22:12:51 +0000
Message-ID: <69318.c534305691@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534305691
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the `mkIf` was changed itself, maybe I remember something of that sort, I don't know.

But what I know - I believe what recursive evaluation of current `master` shows me.

And I may some time look strange at the manual, but I tend to believe the commits and the code in the main `lib`, especially in `modules`, since that is where where all the devs are looking at the stuff.
