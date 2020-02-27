From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.1.11 -> 2.3.1
Date: Thu, 27 Feb 2020 19:01:33 +0000
Message-ID: <80777.c592123151@nixpkgs.nixlore.dev>
In-Reply-To: <80777@nixpkgs.nixlore.dev>
References: <80777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80777#issuecomment-592123151
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @killercup are you OK with disabling the tests?

Yeah, that's fine. As far as I can tell a lot of them depend on the fixtures that mess up the checksum thanks to weird unicode support in some filesystems.
