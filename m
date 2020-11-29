From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 22:56:26 +0000
Message-ID: <87661.c735471097@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735471097
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While we can of course try to educate people about all the settings they may set, I very much doubt this will have any noticeable impact on the problem.

I'm still trying to understand why this is a **burning problem**. I don't see it as a problem, I see it as a room for growth in the GNU/Linux ecosystem :smile:. Blind application of `systemd` sandboxing is one of the (many) problems veteran linux sysadmins see with `systemd`. Not saying they are right, not saying they are wrong... and I **am** saying I want to see us get there, but I want to see us get there "the right way", and without breaking too much stuff along the way.

I can imagine a future where `systemd` sandboxing isn't a mystery to the average upstream software developer. I would suppose hiding everything behind a `1` might not help get us there as fast as if people were to double down on working with upstream... :thinking:
