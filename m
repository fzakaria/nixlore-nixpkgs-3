From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: fix/enhance logging
Date: Wed, 29 Apr 2020 03:32:08 +0000
Message-ID: <81366.c620971515@nixpkgs.nixlore.dev>
In-Reply-To: <81366@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366#issuecomment-620971515
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force-pushed another version, with the patch separated into a file. Also, I made a PR upstream: https://github.com/SystemRage/py-kms/pull/66 . I couldn't use this PR here, though, because the patch is different (the affected lines changed in upstream's master).

@peterhoeg What you write makes perfect sense. However, what is the rationale for not inlining patches? (Just curious.)

I don't mind maintaining the change/the package, although I'm not familiar with the maintenance processes.
