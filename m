From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] More flexible systemd expression for minimal builds
Date: Fri, 22 May 2020 11:03:07 +0000
Message-ID: <72802.c632633642@nixpkgs.nixlore.dev>
In-Reply-To: <72802@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802#issuecomment-632633642
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is in general very useful. I'm a bit concerned about a more minimal version of systemd breaking without us noticing it, however.

@kirelagin This needs a rebase on latest staging (since https://github.com/NixOS/nixpkgs/pull/85334, we don't use a custom fork, but the upstream repo and NixOS-specific patches on top) and a squash as described in https://github.com/NixOS/nixpkgs/pull/72802#issuecomment-554750499.

Also, do you have any thoughts on how we could test a more minimal systemd in a VM test?
