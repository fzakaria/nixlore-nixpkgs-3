From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix RPATH
Date: Mon, 29 May 2017 20:08:37 +0000
Message-ID: <26201.c304724112@nixpkgs.nixlore.dev>
In-Reply-To: <26201@nixpkgs.nixlore.dev>
References: <26201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26201#issuecomment-304724112
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yes, this particular PR may actually introduce runtime dependencies where only build-time deps are necessary.  I didn't check if it happens, but even if it doesn't, it might silently happen in future.  The other PR seems safer to me, at least in this respect.
