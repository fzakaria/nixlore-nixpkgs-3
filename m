From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Teams shows blank window
Date: Wed, 06 May 2020 08:14:52 +0000
Message-ID: <87069.c624506456@nixpkgs.nixlore.dev>
In-Reply-To: <87069@nixpkgs.nixlore.dev>
References: <87069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87069#issuecomment-624506456
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also run GNOME on Wayland but I don’t have this problem.

If you run the `teams` command from terminal it should probably show at least some output. Also it doesn’t go background unless there’s another instance already running.

Can you check `pidof teams` and kill stray Teams processes if there are any? It may take a few attempts since it wants to restart on pretty much any signal >:/
