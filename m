From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos successfully activate broken systemd timer
Date: Wed, 14 Sep 2016 18:00:13 +0000
Message-ID: <18593.c247101694@nixpkgs.nixlore.dev>
In-Reply-To: <18593@nixpkgs.nixlore.dev>
References: <18593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18593#issuecomment-247101694
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat why do you think they are almost identical?
Is build validation almost identical to service activation?

I see this as two completle separate problems, also (probably) they are implemented in different places. One is just pure build time problem, and the other is activation script. I discovered them at once but those are different things. Also it's easier to progress through them as somebody could fix one by one. Where now somebody will fix only one, or have to fix both at the same time.
