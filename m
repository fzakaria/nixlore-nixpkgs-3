From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Harden(ed) NixOS
Date: Tue, 29 Dec 2015 08:22:04 +0000
Message-ID: <7220.c167743609@nixpkgs.nixlore.dev>
In-Reply-To: <7220@nixpkgs.nixlore.dev>
References: <7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7220#issuecomment-167743609
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The performance overhead _is_ negligible, at least from an end user perspective, and pretty much every major distro uses it. I'd say enable by default and add a `build.disableStackProtection` passing `-fno-stack-protector` for HPC users and troublesome packages.
