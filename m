From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesos is broken
Date: Sat, 15 Aug 2020 14:55:15 +0000
Message-ID: <78557.c674407906@nixpkgs.nixlore.dev>
In-Reply-To: <78557@nixpkgs.nixlore.dev>
References: <78557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78557#issuecomment-674407906
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a cleanup PR removing the broken packages (and tests), and also disabling mesos support for spark:

https://github.com/NixOS/nixpkgs/pull/95507

With this PR, spark builds for me at least.
