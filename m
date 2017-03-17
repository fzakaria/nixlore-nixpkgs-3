From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irker: init at 2017-02-12
Date: Fri, 17 Mar 2017 12:24:09 +0000
Message-ID: <23963.c287340714@nixpkgs.nixlore.dev>
In-Reply-To: <23963@nixpkgs.nixlore.dev>
References: <23963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23963#issuecomment-287340714
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a few fixups. Also, wrt. to `meta.platforms = unix` I wonder if you'd need to at least make systemd conditional on `stdenv.isLinux` for that to work; otherwise perhaps just set `platforms = linux`.
