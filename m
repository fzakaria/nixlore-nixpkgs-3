From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs filesystem module support
Date: Tue, 01 Apr 2014 02:41:49 +0000
Message-ID: <2085.c39165530@nixpkgs.nixlore.dev>
In-Reply-To: <2085@nixpkgs.nixlore.dev>
References: <2085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2085#issuecomment-39165530
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The top of nixos/modules/profiles/base.nix says
  # This module defines the software packages included in the "minimal"
  # installation CD.  It might be useful elsewhere.

I had only intend for f2fs be included with with the livecds, and after looking in modules/installer/cd-dvd and modules/profiles this seemed like the best place to include it.
