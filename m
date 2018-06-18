From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2: GS plugin failed to open
Date: Mon, 18 Jun 2018 11:07:49 +0000
Message-ID: <40834.c398019493@nixpkgs.nixlore.dev>
In-Reply-To: <40834@nixpkgs.nixlore.dev>
References: <40834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40834#issuecomment-398019493
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kuamit5516!

This repo is about NixOS & nix, a package manager, package repo and operating system. It looks like you're not a nix/NixOS user and have downloaded PCSX2 from their official website. We are not related to PCSX2 at all other than packaging their application for our OS. This is therefore the wrong place to ask for help.

The correct repo for PCSX2 is https://github.com/PCSX2/pcsx2

However I think it's best to try to solve this yourself before posting there or alternatively ask on their forums and not on github. It looks like the only problem you have is that you are missing needed libraries. PCSX2 is 32bit only, when your OS is a 64bit installation you need to install all of these libraries in their 32bit version.

The PCSX2 project explains how this is done in this document:
https://github.com/PCSX2/pcsx2/wiki/Installing-on-Linux#32-bit-libraries-on-x86_64

Since everyone who wants to use PCSX2 has to install these libraries you will find many examples and tutorials online on how to do this for your OS—in case the above link does not help.
