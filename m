From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Sun, 02 Oct 2016 15:09:28 +0000
Message-ID: <19064.c250976024@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-250976024
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why but all tasks fail to start on this version for me. I get the following message on stderr of the task. I'm using the linux executor to simply run a command.

```
I1002 15:04:23.098440 31274 exec.cpp:161] Version: 1.0.1
E1002 15:04:23.098924 31284 process.cpp:2105] Failed to shutdown socket with fd 7: Transport endpoint is not connected
I1002 15:04:23.098961 31277 exec.cpp:495] Agent exited ... shutting down
```
