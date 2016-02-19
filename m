From: "desiderius" <desiderius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pythonPackages.gunicorn: 19.1.0 -> 19.4.5
Date: Fri, 19 Feb 2016 08:46:05 +0000
Message-ID: <13033.c186119599@nixpkgs.nixlore.dev>
In-Reply-To: <13033@nixpkgs.nixlore.dev>
References: <13033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13033#issuecomment-186119599
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependencies to be checked:
- [ ] test aiohttp
- [ ] review docker_registry (obsolete ?)
- [ ] test pecan (gunicorn is not listed in requirements.txt)
- [ ] review syncserver (19.1.1 is listed in requirements.txt)
