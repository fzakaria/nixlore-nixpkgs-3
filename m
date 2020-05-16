From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: extend addOpenGLRunpath to handle libcuda referencing libraries
Date: Sat, 16 May 2020 19:47:00 +0000
Message-ID: <87968.c629697229@nixpkgs.nixlore.dev>
In-Reply-To: <87968@nixpkgs.nixlore.dev>
References: <87968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87968#issuecomment-629697229
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm - due to some other commit in staging, `/nix/store/x48v9kmvhq4xz587cq8zqb87hpd5z9yy-groff-1.22.4.drv` fails to build.

I rebased this commit on top of an earlier version of staging.
