From: "CallMeAl1973" <CallMeAl1973@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessibility: blind user unable to install nixos
Date: Sun, 09 Jul 2023 18:51:49 +0000
Message-ID: <30760.c1627795109@nixpkgs.nixlore.dev>
In-Reply-To: <30760@nixpkgs.nixlore.dev>
References: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-1627795109
X-GitHub-Login: CallMeAl1973
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most important thing is to begin defining a process. I can’t even begin to test/tinker unless I have a defined way to start speech and or Braille. 
An interesting thought exercise: assume the installer does not automatically load drivers for your display. You boot to a black screen and you have to perform "x" task to enable the display. What should that process look like? 
Well for starters, you would need audible confirmation to know that the system was ready on any level, so maybe a beep from the boot loader.
After that beep, you now know that the system is ready for input, but you still have no output, so the input needs to be something easy. Maybe something like "d" enter to launch the display?
In my opinion, Debian is the gold standard right now when it comes to accessible installs. They've given the process a lot of thought over the years. For reference, documentation on their process can be found here:https://www.debian.org/releases/stable/amd64/ch05s02
