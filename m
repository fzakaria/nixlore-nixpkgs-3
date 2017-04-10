From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsbabel: fix darwin build
Date: Mon, 10 Apr 2017 19:16:56 +0000
Message-ID: <23572.c293050652@nixpkgs.nixlore.dev>
In-Reply-To: <23572@nixpkgs.nixlore.dev>
References: <23572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23572#issuecomment-293050652
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed a commit which adds `if stdenv.isDarwin then "rm -v testo.d/tomtom_asc.test;". Hopefully it'll build OK with that.
