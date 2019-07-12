From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon keyboard input (mostly) ignored
Date: Fri, 12 Jul 2019 03:09:04 +0000
Message-ID: <64641.c510727959@nixpkgs.nixlore.dev>
In-Reply-To: <64641@nixpkgs.nixlore.dev>
References: <64641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64641#issuecomment-510727959
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @joseph-long those appear to be some usability breaking issues.

> Probably unrelated, transparency seems to be broken on my machine... window shadows render as large opaque black borders on windows.

That sounds as if the window manager has crashed. Are both these issues noticed at the same
time occasionally or has the session always been like this?

To help me I'm also going ask if you can provide the following information:

Can you pastebin the output of logs in `/var/log/lightdm`?
Any errors in `journalctl`?
Is it possible you can get a screenshot of the session?
