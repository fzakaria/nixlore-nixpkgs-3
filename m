From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: service not restarted after config change
Date: Tue, 17 Jul 2018 19:17:36 +0000
Message-ID: <43341.c405697061@nixpkgs.nixlore.dev>
In-Reply-To: <43341@nixpkgs.nixlore.dev>
References: <43341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43341#issuecomment-405697061
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg so new connections would use the new config? that would be great.
I don't use that mode currently. Should i?

@nixy maybe it should restart when all connections are closed? then it would cause no problems.

I would not use unattended upgrades, but when i think about this situation, what about an option to reboot the system when necessary (after kernel or glibc update) in that mode? Maybe i create an issue to suggest that.
