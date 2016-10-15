From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Sat, 15 Oct 2016 21:30:46 +0000
Message-ID: <19064.c254012341@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-254012341
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm 

> New mesos containerizer needs its own dependencies that I'm trying to track now.

Which dependencies? (unless you mean e.g. `gzip`, as you point out later on)

> I've encountered problems with sandbox permissions when I set marathon user other than root.

I'll have to try that out; any idea what's going on there?

> Mesos fetcher needs gzip in PATH to unpack uris.

I tried to patch out all the relative paths to executables -- did I miss some?

> Furthermore, we should to rename mesos-slave service to mesos-agent to follow changes in 1.0.

 :+1:
