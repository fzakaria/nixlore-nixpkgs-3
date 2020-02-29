From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: renew after rebuild and on boot
Date: Sat, 29 Feb 2020 14:35:22 +0000
Message-ID: <81371.c592951566@nixpkgs.nixlore.dev>
In-Reply-To: <81371@nixpkgs.nixlore.dev>
References: <81371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81371#issuecomment-592951566
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, sorry. Doing that won't renew the cert only if options changed, for reasons you've described, and can only be useful if no certs were issued at all (like the issue that's addressed in this PR).
