From: "Joibel" <Joibel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-workflows: 4.1.6 -> 4.1.8
Date: Tue, 17 Nov 2026 04:21:35 +0000
Message-ID: <563679.c6938219970@nixpkgs.nixlore.dev>
In-Reply-To: <563679@nixpkgs.nixlore.dev>
References: <563679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563679#issuecomment-6938219970
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117042135.FpUAODTmFsAZeC9QvAlkwLQ4ylhUG6PzUTBmGOBd214@z>

Thanks! `postInstall` runs `argo completion`, which panics on `/etc/protocols` in the Darwin sandbox. Fixed in #589310 (can't push to the bot branch); a Darwin nixpkgs-review there would help.

(Fix done with Claude Code (Claude Opus 5.5), reviewed by me.)
