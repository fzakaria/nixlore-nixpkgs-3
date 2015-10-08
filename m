From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rewrite `fetchgitLocal`
Date: Thu, 08 Oct 2015 12:30:22 +0000
Message-ID: <10176.c146523314@nixpkgs.nixlore.dev>
In-Reply-To: <10176@nixpkgs.nixlore.dev>
References: <10176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10176#issuecomment-146523314
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh. I'm not in favor of using `builtins.currentTime` in Nixpkgs. It's an undocumented misfeature that shouldn't be relied on.
