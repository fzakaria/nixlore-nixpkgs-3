From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] pythonPackages.cherrypy: fix build
Date: Sun, 17 Nov 2019 07:34:06 +0000
Message-ID: <73432.c554720923@nixpkgs.nixlore.dev>
In-Reply-To: <73432@nixpkgs.nixlore.dev>
References: <73432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73432#issuecomment-554720923
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that python37 build works on hydra for darwin https://hydra.nixos.org/build/106807015 the python38 build seems to be broken by aiohttp
