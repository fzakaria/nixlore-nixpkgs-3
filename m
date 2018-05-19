From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq_server: Don't use getconf optimization on non-Linux systems
Date: Sat, 19 May 2018 23:26:30 +0000
Message-ID: <40738.c390439634@nixpkgs.nixlore.dev>
In-Reply-To: <40738@nixpkgs.nixlore.dev>
References: <40738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40738#issuecomment-390439634
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unixtools.* should just be single binaries - no runCommand needed.

Oh right, I forgot about that. @Ericson2314, do those tools work well with the cross system? That is, can we use the `getconf` from there? Maybe point the `getconf` in `all-packages` to that as well?
