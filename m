From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: 1.26.2 -> 1.27.1, fix bootstrap
Date: Mon, 14 Aug 2017 16:14:55 +0000
Message-ID: <28261.c322235177@nixpkgs.nixlore.dev>
In-Reply-To: <28261@nixpkgs.nixlore.dev>
References: <28261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28261#issuecomment-322235177
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be? The actual bits used for bootstrap are from fixed tarballs that are updated orthogonally.  I think they're only updated when "needed" (bugs/etc), to avoid spurious rebuilds.
