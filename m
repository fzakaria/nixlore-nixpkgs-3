From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Mon, 22 Jun 2020 11:34:12 +0000
Message-ID: <88821.c647460398@nixpkgs.nixlore.dev>
In-Reply-To: <88821@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#issuecomment-647460398
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears upstream got moved to `sm64pc/sm64ex`, so I've changed the derivation accordingly + updated to the latest git rev.

It now complains about not being able to find `git`, however [this is for showing the git rev ingame on their `nightly` branch](https://github.com/sm64pc/sm64ex/blob/master/Makefile#L156), which we are not using so we can just ignore it. It still compiles just fine.
