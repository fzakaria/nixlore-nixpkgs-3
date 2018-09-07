From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Fri, 07 Sep 2018 15:21:25 +0000
Message-ID: <45728.c419473944@nixpkgs.nixlore.dev>
In-Reply-To: <45728@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#issuecomment-419473944
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr can we include this in 18.09? It
- updates weechat one minor version
- adds a module that runs weechat in the background (for IRC log persistency)
- adds configurability and script (plugin) support to weechat

Since weechat doesn't have reverse dependencies and breakage is very unlikely I think it should be included. What do you think?
