From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-built packages having issues running on fontconfig 2.13 distros
Date: Fri, 17 Jul 2020 19:11:12 +0000
Message-ID: <82983.c660290787@nixpkgs.nixlore.dev>
In-Reply-To: <82983@nixpkgs.nixlore.dev>
References: <82983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82983#issuecomment-660290787
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#73795 was merged to `staging`, but it hasn't yet made it into `staging-next`.

https://discourse.nixos.org/t/release-process-staging-branches/2799/2 says:

>Every once in a while, the current staging gets forked off into staging-next. The purpose of staging-next is to let the current rebuild finish, detect regressions, stabilize. staging-next is then merged into master.

https://github.com/NixOS/rfcs/blob/531f9807053a0fb5248e5d926be620bf1680f1b3/rfcs/0026-staging-workflow.md doesn't give further details regarding the _frequency_ of this event.

https://hydra.nixos.org/jobset/nixpkgs/staging#tabs-evaluations seems like nothing has happened since June on `staging`. :man_shrugging:
