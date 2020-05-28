From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] summon: init at 0.8.2
Date: Thu, 28 May 2020 10:48:13 +0000
Message-ID: <87969.c635265555@nixpkgs.nixlore.dev>
In-Reply-To: <87969@nixpkgs.nixlore.dev>
References: <87969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87969#issuecomment-635265555
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi - thanks for the contribution!

Is it possible to patch it to use `$PATH` for provider lookups, via `/usr/bin/env` for instance? I agree that having to provide the path to the provider executable is a bit inconvenient.

Also, the PR contains a separate commit that corrects your githubID in the maintainers. Please provide two commits, one for the new pkg and one for the addition to maintainer-list.
