From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-mix: re-add --no-deps-check flag
Date: Tue, 16 Jul 2019 12:36:09 +0000
Message-ID: <64884.c511797362@nixpkgs.nixlore.dev>
In-Reply-To: <64884@nixpkgs.nixlore.dev>
References: <64884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64884#issuecomment-511797362
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`export MIX_NO_DEPS=1` was the important part of that PR, I think `--no-deps-check` was removed because it seems redundant.
