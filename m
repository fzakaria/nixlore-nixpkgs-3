From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weird path issue with dockerTools.buildLayeredImage
Date: Sun, 08 Nov 2020 23:07:10 +0000
Message-ID: <78732.c723679657@nixpkgs.nixlore.dev>
In-Reply-To: <78732@nixpkgs.nixlore.dev>
References: <78732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78732#issuecomment-723679657
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked with nixpkgs revision 197ddbced2a , and I don't get the error described:
```
% docker run -it --rm something bin/jasperstarter
usage: jasperstarter [-h] [--locale <lang>] [-v] [-V] <cmd> ...

type: jasperstarter -h to get help
```
So, I am closing this issue please feel free to reopen if it persists!
