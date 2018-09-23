From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make firefox the default browser
Date: Sun, 23 Sep 2018 23:44:40 +0000
Message-ID: <47204.c423856847@nixpkgs.nixlore.dev>
In-Reply-To: <47204@nixpkgs.nixlore.dev>
References: <47204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47204#issuecomment-423856847
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think there is some confusion here because ```profiles/graphical.nix``` & ```installer/cd-dvd/installation-cd-graphical-base.nix``` do almost the exact same thing. The main difference is one is going into the .iso and the other into the .ova. It seems like we should refactor to avoid duplication here. I'm tracking this in #47256.

Anyway since Firefox was added in #20433, I am considering this just an oversight and something that can be merged right away.
