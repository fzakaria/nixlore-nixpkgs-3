From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Mon, 22 Feb 2021 18:34:06 +0000
Message-ID: <77383.c783582223@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-783582223
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But interestingly the script runs without error if I run it manually.

Is this possibly a race condition and your nix-daemon is restarting as well? 

To clarify - are you running a script from `ExecStart` manually or does it work when you start the service with `systemctl start`?

Thanks for looking into this @Pacman99! I've rebased this to make it easier and running a build to test it. I'll address your suggestions or you can submit a PR to `lool` branch of our fork if you wish.
