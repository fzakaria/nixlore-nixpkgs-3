From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm: Constrain aeson-pretty to <0.8
Date: Thu, 04 Aug 2016 16:08:23 +0000
Message-ID: <17511.c237601531@nixpkgs.nixlore.dev>
In-Reply-To: <17511@nixpkgs.nixlore.dev>
References: <17511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17511#issuecomment-237601531
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like a problem with "fsnotify" on darwin. anyway ... it is an improvement over current status. 

@bradediger if you have any knowledge of how to fix "fsnotify" for darwin that would be a nice next step to get elm working on different platforms

maybe @peti will have some idea how to fix this.
