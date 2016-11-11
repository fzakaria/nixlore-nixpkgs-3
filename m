From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Added an option to set default systemd.exec config
Date: Fri, 11 Nov 2016 11:28:55 +0000
Message-ID: <20335.c259938421@nixpkgs.nixlore.dev>
In-Reply-To: <20335@nixpkgs.nixlore.dev>
References: <20335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20335#issuecomment-259938421
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are the examples I gave not correct use cases?

On Fri, 11 Nov 2016 at 19:46 Eelco Dolstra notifications@github.com wrote:

> I don't think we should add options that really cannot be used correctly.
> If you want to experiment with NoNewPrivileges, you can just change your
> local Nixpkgs tree, of course.
> 
> This option could be useful if it's marked with internal = true to
> implement distro-wide defaults. But it should not be exposed to users.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/20335#issuecomment-259920539, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AB2crP4slqBL0rYCSsXiA01xqsXp0pRvks5q9DmHgaJpZM4KvZ9d
> .
