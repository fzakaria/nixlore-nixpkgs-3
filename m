From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Modularize the firewall and nixify the rules
Date: Fri, 19 Oct 2018 07:28:51 +0000
Message-ID: <23181.c431271044@nixpkgs.nixlore.dev>
In-Reply-To: <23181@nixpkgs.nixlore.dev>
References: <23181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-431271044
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai Per-interface port options was implemented in c60c8aa759b7b3b396a709effefb879ceed96fa6 and has landed in 18.09 but it may have been omitted from the [release notes](https://nixos.org/nixos/manual/release-notes.html#sec-release-18.09).

**EDIT**: As a side note, I'm a bit sad there's no *ipvlan* support in NixOS :( I tried *macvlan* on a VPS but probably due to port security enforcement (or the lack of promiscuous mode), connectivity could not be established. As a result, I haven't been able to test this new feature.
