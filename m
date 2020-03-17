From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Tue, 17 Mar 2020 11:47:50 +0000
Message-ID: <82753.c600027502@nixpkgs.nixlore.dev>
In-Reply-To: <82753@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#issuecomment-600027502
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 look at the code. There are two symlinks that are basically no-ops AFAICT because they link to the build directory in the installPhase.

Those symlinks are than copied to $out with the rest of the source later, so this is correct.
