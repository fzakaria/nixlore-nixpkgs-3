From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 2 weeks
Date: Tue, 12 May 2020 11:54:10 +0000
Message-ID: <87592.c627296242@nixpkgs.nixlore.dev>
In-Reply-To: <87592@nixpkgs.nixlore.dev>
References: <87592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87592#issuecomment-627296242
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan Ouch, good catch. I'll change Hydra to disallow import-from-derivation. (We used to need that for RPM/Debian builds but we're no longer doing those.)
