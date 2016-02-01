From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSChrootEnv requires root, possibly unnecessarily
Date: Mon, 01 Feb 2016 12:23:23 +0000
Message-ID: <11559.c177947823@nixpkgs.nixlore.dev>
In-Reply-To: <11559@nixpkgs.nixlore.dev>
References: <11559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11559#issuecomment-177947823
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still relevant? `buildFHSChrootEnv` is somewhat "meant" to work as `root` because of its "simultaneous multiple users" usage. On the other hand, `buildFHSUserEnv` gained support for running as `root` some time ago.
