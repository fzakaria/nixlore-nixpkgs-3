From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curated package collections, called "channels"
Date: Sun, 17 Feb 2019 04:06:19 +0000
Message-ID: <55924.c464414721@nixpkgs.nixlore.dev>
In-Reply-To: <55924@nixpkgs.nixlore.dev>
References: <55924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55924#issuecomment-464414721
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have something called profiles in nixos that do basically what you are describing. They are just base configurations that you can build on top of. This is much more powerful than metapackages as they can also include configuration as well. We don’t have quite as opinionated as you are describing but it should be possible.

I have thought for a while that we may need a polished desktop oriented distro built on top of NixOS similar to how Manjaro builds on Arch Linux. Haven’t had time to figure it out but it shouldn’t be much harder than writing a really good NixOS configuration.
