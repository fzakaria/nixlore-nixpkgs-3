From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Set KillUserProcesses=no in logind.conf
Date: Mon, 06 Jun 2016 11:32:14 +0000
Message-ID: <16021.c223933950@nixpkgs.nixlore.dev>
In-Reply-To: <16021@nixpkgs.nixlore.dev>
References: <16021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16021#issuecomment-223933950
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would fix it only for me, not for everyone.

I think you can still override this, just by setting the option again; last instance wins. I'm willing to break it out into a config option, though.
