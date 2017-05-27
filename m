From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: 1.0.53.758 -> 1.0.55.487 breaking builds in 17.03 and unstable
Date: Sat, 27 May 2017 01:13:41 +0000
Message-ID: <26141.c304416643@nixpkgs.nixlore.dev>
In-Reply-To: <26141@nixpkgs.nixlore.dev>
References: <26141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26141#issuecomment-304416643
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're building 1.0.53.758, not 1.0.55.487. That means you don't have the update (b7290d3af5f9ea27ed4e60635bae469899e5e83e) yet. It hasn't been backported to 17.03 yet.
