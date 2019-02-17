From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curated package collections, called "channels"
Date: Sun, 17 Feb 2019 08:48:41 +0000
Message-ID: <55924.c464430132@nixpkgs.nixlore.dev>
In-Reply-To: <55924@nixpkgs.nixlore.dev>
References: <55924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55924#issuecomment-464430132
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have something called profiles in nixos that do basically what you are describing. They are just base configurations that you can build on top of. This is much more powerful than metapackages as they can also include configuration as well. We don’t have quite as opinionated as you are describing but it should be possible.

This is funny. I almost called them that as well, but the channel metaphor came to mind first. How come these profiles are not alluded to in the NixOS Manual? This seems a pretty key concept in setting up the system.

> I have thought for a while that we may need a polished desktop oriented distro built on top of NixOS similar to how Manjaro builds on Arch Linux. Haven’t had time to figure it out but it shouldn’t be much harder than writing a really good NixOS configuration.

Yes. Yes, there needs to be an easier way to get from zero to desktop. However, if you're thinking of imitating the Archlinux/Manjaro split (not saying you are, since it isn't clear), I'd advise against it. It is bad to pollute the global namespace of OS's and particularly Linux distributions. It is already a headache trying to orient oneself in the Linux world with all these distro variants out there that are largely duplicative but *could be* completely different under the hood or *could be* just the same with a few odd tweaks but feel entirely different, and *could* have their own idiosyncratic way of managing x or y, meaning that whatever tutorial or Q/A website you found on the internet *could be* partially or entirely wrong. Giving people too many things to think about and compare, and splitting their attention and efforts is a huge problem with Linux. I call it ***distro-itis***. Users will constantly have to think "what's the difference between x and y", and it'll generate a whole slew of duplicate and disorganized questions on help forums.
