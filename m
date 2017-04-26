From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce for the kernel package in grsecurity.enable is a bit awkward
Date: Wed, 26 Apr 2017 15:45:46 +0000
Message-ID: <25246.c297453739@nixpkgs.nixlore.dev>
In-Reply-To: <25246@nixpkgs.nixlore.dev>
References: <25246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25246#issuecomment-297453739
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See my comment on 98935c7103927690b4ca366a2763140081615794 about asserts on the kernel. It's possible I was using it incorrectly, so if you have the inclination, please do try something similar.

I wonder, do you get enough console output to determine why the default kernel fails to boot?
