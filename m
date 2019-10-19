From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase, keybase-gui, kbfs: 4.6.0 -> 4.7.2, added dependencies
Date: Sat, 19 Oct 2019 01:07:22 +0000
Message-ID: <71287.c544034054@nixpkgs.nixlore.dev>
In-Reply-To: <71287@nixpkgs.nixlore.dev>
References: <71287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71287#issuecomment-544034054
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@judaew Are these used during the build, or are the executable/s needed in PATH during runtime?
If so we need to hardcode the paths in the source code.
