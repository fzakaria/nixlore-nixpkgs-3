From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Mon, 07 Oct 2019 19:23:41 +0000
Message-ID: <69559.c539165321@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-539165321
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Sorry, I think I gave some bad information on Friday. I do see your fix included in master, I was in a detached head position on my repo from working on another issue and didn't realize.

I did a rebuild against my local copy of `nixpkgs` today and I still have the issue even with your fix in place. So maybe it's something else causing the issue.

`system-config-printer` has always worked for me though for whatever reason I don't have icons showing in that application, though that's probably a different issue.

If you have any suggestions on how to diagnose the issue I'm happy to help I don't have a great deal of knowledge about the working of dbus, but I can run stuff on this configuration.

As far as the declarative printers goes, I did notice that feature was recently merged as it came up while I was investigating this issue. It doesn't seem to affect printers set up by other means so I was hoping to give it a try after resolving this issue.
