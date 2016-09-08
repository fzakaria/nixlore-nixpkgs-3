From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix.optimise service
Date: Thu, 08 Sep 2016 14:34:26 +0000
Message-ID: <18378.c245617687@nixpkgs.nixlore.dev>
In-Reply-To: <18378@nixpkgs.nixlore.dev>
References: <18378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18378#issuecomment-245617687
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is that the nix.conf option affords little control over when optimization occurs. I've had it enabled for a long time with no ill effect, but perhaps some users may want to run it only at specific intervals.
