From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLive cannot compile TikZ examples any more
Date: Sat, 06 Jun 2015 09:34:30 +0000
Message-ID: <2292.c109557947@nixpkgs.nixlore.dev>
In-Reply-To: <2292@nixpkgs.nixlore.dev>
References: <2292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2292#issuecomment-109557947
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry, I just noticed that latex was installed globally, and my system is still on an older channel. Installing with nix-env fixes the issue. I think this can be closed in that case?
