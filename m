From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyfugue: init at 50b8
Date: Wed, 05 Oct 2016 17:41:27 +0000
Message-ID: <19224.c251745729@nixpkgs.nixlore.dev>
In-Reply-To: <19224@nixpkgs.nixlore.dev>
References: <19224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19224#issuecomment-251745729
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KibaFox I'm unaware of any way of testing on darwin (but then again I know nothing about that platform). I think it's acceptable to disable darwin hydra builds and wait until a darwin user contributes a fix.

As far as I can tell, the error is due to use of a legacy typedef (`caddr_t`) which shouldn't be too hard to fix, but then there may be other problems.
