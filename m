From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stress-ng: 0.10.02 -> 0.10.05, fix w/musl
Date: Mon, 16 Sep 2019 17:38:30 +0000
Message-ID: <68918.c531880512@nixpkgs.nixlore.dev>
In-Reply-To: <68918@nixpkgs.nixlore.dev>
References: <68918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68918#issuecomment-531880512
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(updated to limit sysinfo workaround to musl, as it's not needed for glibc even if safe)
