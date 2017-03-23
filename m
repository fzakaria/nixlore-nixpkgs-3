From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running updatedb on the cli tries to write to /nix/store which is a read-only file system
Date: Thu, 23 Mar 2017 22:23:44 +0000
Message-ID: <24250.c288878833@nixpkgs.nixlore.dev>
In-Reply-To: <24250@nixpkgs.nixlore.dev>
References: <24250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24250#issuecomment-288878833
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduces on my system - taking a look.

`locate` is quite a basic tool, so it would be good to get this working. Looking to aid investigation.
