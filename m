From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service does not start
Date: Tue, 25 Jul 2017 14:39:30 +0000
Message-ID: <27637.c317758910@nixpkgs.nixlore.dev>
In-Reply-To: <27637@nixpkgs.nixlore.dev>
References: <27637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27637#issuecomment-317758910
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ docker --version
Docker version 17.03.2-ce, build f5ec1e2
```
disabling liveRestore makes docker work fine. It says that liveRestore and swarm mode cannot be combined, but swarm cannot be disabled via nixos.
