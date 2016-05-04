From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: keep source files for IDE support
Date: Wed, 04 May 2016 03:10:16 +0000
Message-ID: <15155.c216731492@nixpkgs.nixlore.dev>
In-Reply-To: <15155@nixpkgs.nixlore.dev>
References: <15155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15155#issuecomment-216731492
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree 25MB is not a lot (EDIT: but of course, it adds up over time ...)

If all IDEs/editors/whatever end up setting `JAVA_HOME` independently in their wrappers anyway, it does make some sense to do what @danbst is suggesting, though, so that only IDE/editor users need bear the cost. I don't know anything about java, though, so ultimately this is something y'all need to figure out.
