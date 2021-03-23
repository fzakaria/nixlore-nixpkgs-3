From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Tue, 23 Mar 2021 22:28:35 +0000
Message-ID: <36392.c805308981@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-805308981
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on
OS: NixOS unstable
Host: Thinkpad X1 Carbon Gen 6
Kernel: 5.4.96

Upgraded yesterday (23 Mar 2021).

I get this after sleep. The laptop screen goes blank. However the external screens continue to work (I have two). I'm using Wayland (Sway), and the screen arrangement that I set prior to sleep is lost. Switching to a console (Ctrl-Super-Alt-F1) shows me the error, and switching to another console (Ctrl-Super-Alt-F2) works as usual. From there I can kill Sway and everything returns to normal.
