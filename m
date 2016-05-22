From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java segfaults when running JOSM
Date: Sun, 22 May 2016 23:56:35 +0000
Message-ID: <15117.c220864495@nixpkgs.nixlore.dev>
In-Reply-To: <15117@nixpkgs.nixlore.dev>
References: <15117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15117#issuecomment-220864495
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm; this remains a problem. I have a similar stack-trace from Minecraft, which I'd been fighting all day. It never occurred to me to go _this_ far back.

If I can find a working revision, I'll try to bisect it. I'll get back to you on that later.

Edit: I can confirm that the revision before 817145e does not have the problem. (I can't confirm that it does.)
