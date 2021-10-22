From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: qt + glx broken / segfault / "Could not initialize GLX"
Date: Fri, 22 Oct 2021 16:56:50 +0000
Message-ID: <85866.c949806684@nixpkgs.nixlore.dev>
In-Reply-To: <85866@nixpkgs.nixlore.dev>
References: <85866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85866#issuecomment-949806684
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~We're also seeing what looks like this with @lopsided98's Gazebo 11 derivation on Ubuntu 20.04.~~

Disregard, it turned out to be something related to automatic executable wrapping instead! The GL-related warnings were a red herring and because I was doing some of the testing on a headless machine.
