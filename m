From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups: 2.2.2 -> 2.2.6
Date: Tue, 05 Dec 2017 14:48:24 +0000
Message-ID: <32207.c349325889@nixpkgs.nixlore.dev>
In-Reply-To: <32207@nixpkgs.nixlore.dev>
References: <32207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32207#issuecomment-349325889
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `lib/cups` on Linux is `libexec/cups` on Darwin, previously the latter remained in `$lib`, now I move it to `$out` just like on Linux.

This is essentially ready, some more testing and I'll merge this.
