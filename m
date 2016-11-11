From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3 4.13 update
Date: Fri, 11 Nov 2016 13:50:36 +0000
Message-ID: <20296.c259961025@nixpkgs.nixlore.dev>
In-Reply-To: <20296@nixpkgs.nixlore.dev>
References: <20296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20296#issuecomment-259961025
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, for `autoreconf` to work it is sufficient to add `autoreconfHook` to the `nativeBuildInputs` (see https://github.com/NixOS/nixpkgs/pull/20345/commits/092d7e9705e5dae05be0b59c7df02f1b460ff8ab#diff-931be7832374b1b1e5333a952c328a38R14).
