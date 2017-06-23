From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSHD doesn't work.
Date: Fri, 23 Jun 2017 08:52:30 +0000
Message-ID: <26776.c310610628@nixpkgs.nixlore.dev>
In-Reply-To: <26776@nixpkgs.nixlore.dev>
References: <26776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26776#issuecomment-310610628
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warnings when using `services.openssh.startWhenNeeded` can be ignored.
I would say it is not a bug, but intended behavior.
