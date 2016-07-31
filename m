From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-artwork: make the standard nixos grub background default
Date: Sun, 31 Jul 2016 16:11:25 +0000
Message-ID: <17405.c236438851@nixpkgs.nixlore.dev>
In-Reply-To: <17405@nixpkgs.nixlore.dev>
References: <17405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17405#issuecomment-236438851
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a real fork of the themes would make it easier to track upstream changes. Also, if it's a true fork and a standalone package, we can just have an `artwork` NixOS option that takes an artwork package, opening users up to (potentially) more than just the two options presented here!
