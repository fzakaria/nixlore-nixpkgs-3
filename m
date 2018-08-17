From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells: Avoid overriding the environment for other child shells
Date: Fri, 17 Aug 2018 16:57:21 +0000
Message-ID: <44720.c413926845@nixpkgs.nixlore.dev>
In-Reply-To: <44720@nixpkgs.nixlore.dev>
References: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720#issuecomment-413926845
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went with `/etc/common-environment` removing `system.build.setEnvironment` (didn't seem like much of a point eg. linking `/etc/common-environment` to `system.build.setEnvironment`).
