From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Wed, 22 Jan 2020 21:23:08 +0000
Message-ID: <78286.c577392025@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-577392025
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to investigate and report back when i have time.

I have an Intel Skylake Asus laptop.

So far i've discovered that i also have this issue under Ubuntu. I was very surprised, because i believe that previously suspend worked under at least one OS (i have a multiboot system). So i suspected that the issue could be caused by some recently installed Gnome Shell Extension. I tried disabling [Caffeine](https://extensions.gnome.org/extension/517/caffeine/), and this seemed to have resolved the issue under Ubuntu, but not under NixOS...
