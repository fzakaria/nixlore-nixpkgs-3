From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Thu, 20 Jul 2017 07:59:03 +0000
Message-ID: <27196.c316627439@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-316627439
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if I understand correctly we just need to fix ghcjs (according to your fork and hydra). Then this branch can be closed.

Yes, `ghcjs` is the only remaining build failure to be fixed. The other errors were there before this effort started and are probably not related to multiple outputs.
