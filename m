From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap sbt with $JAVA_HOME
Date: Sat, 08 Aug 2015 22:03:46 +0000
Message-ID: <9148.c129056779@nixpkgs.nixlore.dev>
In-Reply-To: <9148@nixpkgs.nixlore.dev>
References: <9148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9148#issuecomment-129056779
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti You’re right, this was a non-working mix of `zsh` and `bash` syntax.

Now it should work, tested it with `JAVA_HOME` set and unset and then looked into the `/proc/<pid>/environ` output whether it was set correctly.
