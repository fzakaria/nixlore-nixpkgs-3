From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation.nixos.enable: Default to false
Date: Sat, 11 Apr 2020 00:15:35 +0000
Message-ID: <83871.c612276318@nixpkgs.nixlore.dev>
In-Reply-To: <83871@nixpkgs.nixlore.dev>
References: <83871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83871#issuecomment-612276318
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

documentation should not be an opt-in

if you want users to opt-out, make it more visible in documentation with a note about its time savings
maybe output a reminder when evaluating this option that it can be turned off

perhaps a better way of making this kind of stuff visible, but probably a lot of work, could be to
make a `systemd-analyze` like tool for Nix
so users can decide for themselves if a feature is worth the (time) cost
