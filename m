From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many of our NixOS services run as root and shouldn't
Date: Sun, 30 May 2021 12:00:06 +0000
Message-ID: <11908.c850988490@nixpkgs.nixlore.dev>
In-Reply-To: <11908@nixpkgs.nixlore.dev>
References: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-850988490
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general this issue remains a goal of NixOS . How often, and by whom, the issue is worked on varies. I'll be writing a PR to run our `phpfpm` service entirely without `root` once `21.05` is out, for example.

It might be a good idea to compile a list of services that run as the `root` user and then classify which ones don't need to, giving this issue a concrete task list.

I'm not sure if anyone is interested in compiling that list, though.
