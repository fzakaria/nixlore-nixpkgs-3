From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins test fails
Date: Tue, 13 May 2014 09:10:08 +0000
Message-ID: <2308.c42932976@nixpkgs.nixlore.dev>
In-Reply-To: <2308@nixpkgs.nixlore.dev>
References: <2308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2308#issuecomment-42932976
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if a VM test fails, it returns 0 but creates $out/nix-support/failed. This allows it to have a Hydra build result (the log) even when it fails.
