From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default kernel hard-locks on unstable
Date: Mon, 26 Oct 2015 09:29:31 +0000
Message-ID: <10607.c151076936@nixpkgs.nixlore.dev>
In-Reply-To: <10607@nixpkgs.nixlore.dev>
References: <10607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10607#issuecomment-151076936
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had similar problems and was able to get the console to stay on during a crash, it said something about a hung task, the key to debuging it was to "setterm -blank 0 -powerdown 0" from the console, so the tty would stay on even after it froze up

i was also doing hardware changes at the time, so i wasn't sure if it was the software or hardware though
