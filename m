From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mnemosyne: Fix Qt related segfault and OpenGL warning
Date: Sat, 11 Apr 2020 09:29:42 +0000
Message-ID: <84954.c612377586@nixpkgs.nixlore.dev>
In-Reply-To: <84954@nixpkgs.nixlore.dev>
References: <84954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84954#issuecomment-612377586
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around cherrypy failures by skipping tests there. It didn't affect mnemosyne.

There's also #84897
