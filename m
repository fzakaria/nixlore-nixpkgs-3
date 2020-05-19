From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Tue, 19 May 2020 17:08:30 +0000
Message-ID: <72597.c630955826@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-630955826
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir You are right, I had to stop using the graphical pinentry because the agent would open a window on the X server when in a remote shell. ncurses works mostly fine but there is always that ssh-agent [issue](https://unix.stackexchange.com/questions/280879).
