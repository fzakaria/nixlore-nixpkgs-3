From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Fri, 13 Dec 2019 09:20:47 +0000
Message-ID: <74242.c565365784@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#issuecomment-565365784
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still working on the other cinnamon packages in parallel in https://github.com/mkg20001/nixpkgs (this is where I keep all the stuff that is going to be up streamed eventually)

Edit: The reason because I don't want to push it into this PR, is because it's a gigantic mixture of all the patches and it would be too much effort to split commits, since I'd need to pull them in for testing everytime

I've stumbled upon https://github.com/NixOS/nixpkgs/issues/9415 because cinnamon fails to load opengl and that seems to be the reason

Also some module fails to find network manager libraries, so some NM stuff is still broken and it can't find adwaita (which package is it in? I've already added gtk3, unsure if I added it to the right package as build input)

Aside from that I've got the desktop working so far without bugs, just the cinnamon spices & nemo extensions are missing

![screenshot](https://user-images.githubusercontent.com/7735145/70788851-1ef49e80-1d92-11ea-84d3-2006002dc223.png)
