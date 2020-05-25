From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: increase parallelism on aarch64
Date: Mon, 25 May 2020 06:23:15 +0000
Message-ID: <78347.c633399859@nixpkgs.nixlore.dev>
In-Reply-To: <78347@nixpkgs.nixlore.dev>
References: <78347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78347#issuecomment-633399859
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat is it because ghc takes so much time (on aarch64) that it's only built on the release channel, and not the unstable channel? I've been trying to use ghc on aarch64 lately and noticed that I have to compile all ghc-related packages myself.
