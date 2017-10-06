From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: fix Ruby and libffi libraries on Darwin
Date: Fri, 06 Oct 2017 10:11:30 +0000
Message-ID: <30094.c334715075@nixpkgs.nixlore.dev>
In-Reply-To: <30094@nixpkgs.nixlore.dev>
References: <30094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30094#issuecomment-334715075
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zzamboni Oh, I misinterpreted that `stdenv.lib.optionalString (! stdenv.isDarwin)` existed before, rather than just introduced.
