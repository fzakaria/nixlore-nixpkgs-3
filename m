From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-power-man crash on resume from suspend
Date: Sun, 15 Apr 2018 22:29:07 +0000
Message-ID: <8595.c381443149@nixpkgs.nixlore.dev>
In-Reply-To: <8595@nixpkgs.nixlore.dev>
References: <8595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8595#issuecomment-381443149
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around the problem by overriding `xfce4-power-manager` with the GTK+3 version. The problem is that GTK+3 version also has a major bug (at least, on all machines I've tried): it takes  20-30 seconds longer to start than all other DE-related processes.
