From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.36.1 -> 0.38.0
Date: Mon, 11 Apr 2016 10:32:05 +0000
Message-ID: <14587.c208275633@nixpkgs.nixlore.dev>
In-Reply-To: <14587@nixpkgs.nixlore.dev>
References: <14587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14587#issuecomment-208275633
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I'm guessing previous submitter needed a specific version of MyGUI, but right now it works with the latest (3.2.2)
- Ogre as a game engine I guess is quite big. Also it depends on nvidia-cg-toolkit, which is nonfree. I would very much rather not add a unneeded non-free dependency if possible. "grep -R mygui nixpkgs/pkgs" shows only stuntrally as requiring MyGUI. I will try to add a withOgre flag to MyGUI.
- I played it once without setting the option and didn't notice anything. Maybe there was something on the command line, but I wasn't paying attention. However, I didn't run into the problem during my 5 min of play,
