From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add expressions for the rogue-like brogue and libtcod
Date: Fri, 06 May 2016 07:07:12 +0000
Message-ID: <15244.c217366032@nixpkgs.nixlore.dev>
In-Reply-To: <15244@nixpkgs.nixlore.dev>
References: <15244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15244#issuecomment-217366032
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The obvious approach is to copy the stuff into `$out/share/brogue` instead and then generate a wrapper that cd's into that dir and executes the binary.
