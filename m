From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: fix create role
Date: Sun, 17 Sep 2017 20:43:11 +0000
Message-ID: <28874.c330083087@nixpkgs.nixlore.dev>
In-Reply-To: <28874@nixpkgs.nixlore.dev>
References: <28874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28874#issuecomment-330083087
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The important things are only the fixes for systemd and ncurses. It is a full rebuild as we also cherry-picked https://github.com/NixOS/nixpkgs/pull/27598 which only applies to Darwin but includes a change to the cc-wrapper. We're trying to maintain 17.09 as a stable channel for Darwin.

So the chance of breakage is near zero but the full rebuild is annoying. :)
