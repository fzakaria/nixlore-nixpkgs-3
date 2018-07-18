From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Wed, 18 Jul 2018 15:33:02 +0000
Message-ID: <42075.c405973976@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-405973976
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main error I'm seeing is this:
`shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory`

I don't know if it's related to why the log window is now empty but if I had to guess, that'd be the main problem.

There also seems to be a grep process running when installing a game, but once that died I did get actual logs out of it:
![image](https://user-images.githubusercontent.com/6174343/42892085-ec77c07e-8a7e-11e8-9e23-ebac3455e2f5.png)

I'm also getting an issue with the FreeType font libraries, if I just leave it go for a while...
![image](https://user-images.githubusercontent.com/6174343/42892159-227a16f4-8a7f-11e8-8d12-6875962fea7b.png)

So it seems that it does go, just very, *very* slowly.
