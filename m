From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build octave on macos
Date: Mon, 23 Mar 2020 08:17:24 +0000
Message-ID: <83185.c602448103@nixpkgs.nixlore.dev>
In-Reply-To: <83185@nixpkgs.nixlore.dev>
References: <83185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83185#issuecomment-602448103
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if having some CLI-only version on Darwin (with `-iA` used to pick one or the other) would be a good idea, but well, it is a no-op on Linux and seems to fix something on macOS.
