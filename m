From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8: fails on darwin with "Error compiling query code"
Date: Tue, 31 Mar 2020 19:14:19 +0000
Message-ID: <83772.c606819847@nixpkgs.nixlore.dev>
In-Reply-To: <83772@nixpkgs.nixlore.dev>
References: <83772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83772#issuecomment-606819847
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should give graalvm-ce a try (not in nix) and see if it's an upstream issue or if it's a nixos issue.

(I'm going to see if I can upgrade graalvm8 to 19.3 or 20, but I'm on NixOS - so it may not help)
