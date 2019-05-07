From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/70] Update macOS to 10.12
Date: Tue, 07 May 2019 16:56:18 +0000
Message-ID: <56744.c490162871@nixpkgs.nixlore.dev>
In-Reply-To: <56744@nixpkgs.nixlore.dev>
References: <56744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56744#issuecomment-490162871
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @matthewbauer After reading your post I realised that we didn't update `MACOSX_DEPLOYMENT_TARGET`, not a big deal but perhaps we should?

Yeah that would be a good idea! Also removing the `gl_cv_func_getcwd_abort_bug` thing should be possible
