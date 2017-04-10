From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dogpile_cache: 0.5.4 -> 0.6.2
Date: Mon, 10 Apr 2017 19:15:29 +0000
Message-ID: <24766.c293050247@nixpkgs.nixlore.dev>
In-Reply-To: <24766@nixpkgs.nixlore.dev>
References: <24766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24766#issuecomment-293050247
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reverse dependency `pythonPackages.cinderclient` is broken before this patch, so nox fails
