From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Fri, 01 Aug 2025 08:59:13 +0000
Message-ID: <81815.c3143794534@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-3143794534
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> UPDATE: tried to nix-compile shaketracker:

https://github.com/coderofsalvation/shaketracker/commit/2e76698f31d5a7018cc82d62398db73d98670021

I've got various old compiler shenanigans out of the way, unfortunately I got stuck on the gtkmm dependency, as mentioned in the README.md (Feel free to have a stab at it).
iirc shaketracker had an interesting unique concept of 'variables', so would be awesome to have as a nixpkg at some point:

![](https://dl.acm.org/cms/attachment/6ec80b08-a915-4357-a03a-05960d5dcc44/4349f4.jpg)
