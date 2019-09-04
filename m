From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.16.0 -> 1.17.0
Date: Wed, 04 Sep 2019 07:17:55 +0000
Message-ID: <68048.c527775812@nixpkgs.nixlore.dev>
In-Reply-To: <68048@nixpkgs.nixlore.dev>
References: <68048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68048#issuecomment-527775812
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's fair, still seems odd it doesn't look in XDG dirs for user config (not sure if that makes sense for this scenario). But if it's just meant to be used through a module (like a daemon), and the module has correct behavior, then I'm not going to hate :)
