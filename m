From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an errata section?
Date: Sun, 30 Apr 2017 14:18:03 +0000
Message-ID: <25300.c298234898@nixpkgs.nixlore.dev>
In-Reply-To: <25300@nixpkgs.nixlore.dev>
References: <25300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25300#issuecomment-298234898
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB errata are for changes already committed to master.  The purpose is not to determine what to integrate, but to document changes that must be backported to release despite violating the stable contract. If done consistently, this helps increase confidence that `nixos-rebuild` against a stable release channel won't have unexpected side-effects.
