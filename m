From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM gone in 18.09?
Date: Fri, 12 Apr 2019 11:35:41 +0000
Message-ID: <47760.c482541750@nixpkgs.nixlore.dev>
In-Reply-To: <47760@nixpkgs.nixlore.dev>
References: <47760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47760#issuecomment-482541750
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same same for 19.03, also switching to a tty with ctrl-alt-f3 and logging in as a root and running loginctl kill-user $myuser and removing /home/$myuser/.config/ksmserverrc wiped all the weirdness:
https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-434022760
