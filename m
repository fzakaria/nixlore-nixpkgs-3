From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybinding/keyboard issues under GNOME
Date: Fri, 06 Dec 2019 21:57:53 +0000
Message-ID: <75110.c562751916@nixpkgs.nixlore.dev>
In-Reply-To: <75110@nixpkgs.nixlore.dev>
References: <75110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75110#issuecomment-562751916
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome binds `Super-N` to `switch-application-n` by default (where `n` refers to the nth application in the dash). As far as I know having two actions bound to the same key combo results in only one of the actions being bound. And it's random from start to start which actions get there «first». So I'm fairly certain this is an upstream issue.
